use crate::api::{CancelToken, ErrorType, Events, ServerConfig, TUpdate, Value};
use crate::frb_generated::StreamSink;
use crate::wormhole::handler::{gen_progress_handler, gen_transit_handler};
use crate::wormhole::helpers::{gen_app_config, gen_relay_hints, sanitize_filename};
use async_std::fs::OpenOptions;
use magic_wormhole::{transfer, transit, Code, MailboxConnection, Wormhole};
use std::fs;
use std::path::{Path, PathBuf};
use std::rc::Rc;

const MAX_COLLISION_ATTEMPTS: usize = 10_000;

pub async fn request_file(
    raw_code: String,
    storage_folder: String,
    server_config: ServerConfig,
    actions: StreamSink<TUpdate>,
    cancel: &CancelToken,
) {
    let actions = Rc::new(actions);

    if cancel.is_cancelled() {
        return;
    }

    // push event that we are in connection state
    let _ = actions.add(TUpdate::new(Events::Connecting, Value::Int(0)));

    let relay_hints = match gen_relay_hints(&server_config) {
        Ok(v) => v,
        Err(_) => {
            let _ = actions.add(TUpdate::new(
                Events::Error,
                Value::Error(ErrorType::ConnectionError),
            ));
            return;
        }
    };
    let appconfig = gen_app_config(&server_config);

    let code_res: Result<Code, _> = raw_code.parse();
    let code: Code = match code_res {
        Ok(code) => code,
        Err(e) => {
            let _ = actions.add(TUpdate::new(
                Events::Error,
                Value::ErrorValue(ErrorType::ParseCodeError, e.to_string()),
            ));
            return;
        }
    };

    let mailbox_connection = match cancel
        .guard(MailboxConnection::connect(appconfig, code, true))
        .await
    {
        None => return,
        Some(Ok(v)) => v,
        Some(Err(e)) => {
            let _ = actions.add(TUpdate::new(
                Events::Error,
                Value::ErrorValue(ErrorType::ConnectionError, e.to_string()),
            ));
            return;
        }
    };

    let wormhole = match cancel.guard(Wormhole::connect(mailbox_connection)).await {
        None => return,
        Some(Ok(v)) => v,
        Some(Err(e)) => {
            let _ = actions.add(TUpdate::new(
                Events::Error,
                Value::ErrorValue(ErrorType::FileRequestError, e.to_string()),
            ));
            return;
        }
    };

    let req = match transfer::request_file(
        wormhole,
        relay_hints,
        transit::Abilities::ALL,
        cancel.future(),
    )
    .await
    {
        Ok(v) => v,
        Err(e) => {
            if !cancel.is_cancelled() {
                let _ = actions.add(TUpdate::new(
                    Events::Error,
                    Value::ErrorValue(ErrorType::FileRequestError, e.to_string()),
                ));
            }
            return;
        }
    };

    /* If None, the task got cancelled */
    let req = match req {
        Some(req) => req,
        None => return,
    };

    let file_name = sanitize_filename(&req.file_name());
    let file_path = Path::new(storage_folder.as_str()).join(file_name);
    let file_path = match find_free_filepath(file_path) {
        None => {
            let _ = actions.add(TUpdate::new(
                Events::Error,
                Value::Error(ErrorType::NoFilePathFound),
            ));
            return;
        }
        Some(s) => s,
    };

    let mut file = match OpenOptions::new()
        .write(true)
        .create_new(true)
        .open(&file_path)
        .await
    {
        Ok(v) => v,
        Err(e) => {
            let _ = actions.add(TUpdate::new(
                Events::Error,
                Value::ErrorValue(ErrorType::FileOpen, e.to_string()),
            ));
            return;
        }
    };

    let on_progress = gen_progress_handler(Rc::clone(&actions));
    let transit_handler = gen_transit_handler(Rc::clone(&actions));

    let result = req
        .accept(transit_handler, on_progress, &mut file, cancel.future())
        .await;

    if cancel.is_cancelled() {
        drop(file);
        let _ = fs::remove_file(&file_path);
        return;
    }

    if let Err(e) = result {
        drop(file);
        let _ = fs::remove_file(&file_path);
        let _ = actions.add(TUpdate::new(
            Events::Error,
            Value::ErrorValue(ErrorType::TransferError, e.to_string()),
        ));
        return;
    }

    let _ = actions.add(TUpdate::new(
        Events::Finished,
        Value::String(file_path.to_str().unwrap_or_default().to_string()),
    ));
}

/// Find the next free filepath using bounded numeric suffixes (`name (1).ext`, `name (2).ext`, ...).
fn find_free_filepath(path: PathBuf) -> Option<PathBuf> {
    if !path.exists() {
        return Some(path);
    }

    let stem = path.file_stem()?.to_str()?;
    let ext = path.extension().and_then(|x| x.to_str()).unwrap_or("");
    let parent = path.parent();

    for index in 1..=MAX_COLLISION_ATTEMPTS {
        let candidate_name = if ext.is_empty() {
            format!("{stem} ({index})")
        } else {
            format!("{stem} ({index}).{ext}")
        };
        let candidate = match parent {
            Some(p) => p.join(&candidate_name),
            None => PathBuf::from(&candidate_name),
        };
        if !candidate.exists() {
            return Some(candidate);
        }
    }

    None
}

#[cfg(test)]
mod tests {
    use super::find_free_filepath;
    use std::fs::{self, File};

    #[test]
    fn find_free_filepath_uses_numeric_suffix() {
        let dir = std::env::temp_dir().join(format!("wormhole_test_{}", fastrand::u64(..)));
        fs::create_dir_all(&dir).unwrap();

        let base = dir.join("report.pdf");
        assert_eq!(find_free_filepath(base.clone()), Some(base.clone()));

        File::create(&base).unwrap();
        let first = dir.join("report (1).pdf");
        assert_eq!(find_free_filepath(base.clone()), Some(first.clone()));

        File::create(&first).unwrap();
        let second = dir.join("report (2).pdf");
        assert_eq!(find_free_filepath(base), Some(second));

        let _ = fs::remove_dir_all(&dir);
    }
}
