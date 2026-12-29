use std::{collections::HashMap, fs, rc::Rc};

use magic_wormhole::{
    transfer::{self, TransferError},
    transit, MailboxConnection, Wormhole,
};

use crate::{
    api::{CancelToken, ErrorType, Events, ServerConfig, TUpdate, Value},
    frb_generated::StreamSink,
};

use super::{
    handler::{gen_progress_handler, gen_transit_handler},
    helpers::{gen_app_config, gen_relay_hints},
    zip::create_zip_file,
};

pub async fn send_files(
    name: String,
    files: HashMap<String, String>,
    code_length: u8,
    temp_file_path: String,
    server_config: ServerConfig,
    actions: Rc<StreamSink<TUpdate>>,
    cancel: &CancelToken,
) {
    let temp_file = match create_zip_file(files, temp_file_path, actions.clone(), cancel) {
        Ok(Some(v)) => v,
        Ok(None) => return,
        Err(e) => {
            let _ = actions.add(TUpdate::new(
                Events::Error,
                Value::ErrorValue(ErrorType::ZipFileError, e.to_string()),
            ));
            return;
        }
    };

    send_file(
        format!("{}.zip", name),
        temp_file.clone(),
        code_length,
        server_config,
        actions,
        cancel,
    )
    .await;

    let _ = fs::remove_file(&temp_file);
}

pub async fn send_file(
    file_name: String,
    file_path: String,
    code_length: u8,
    server_config: ServerConfig,
    actions: Rc<StreamSink<TUpdate>>,
    cancel: &CancelToken,
) {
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

    let mailbox_connection = match cancel
        .guard(MailboxConnection::create(appconfig.clone(), code_length as usize))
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

    let code = mailbox_connection.code();
    let _ = actions.add(TUpdate::new(Events::Code, Value::String(code.to_string())));

    let wormhole = match cancel.guard(Wormhole::connect(mailbox_connection)).await {
        None => return,
        Some(Ok(v)) => v,
        Some(Err(e)) => {
            let _ = actions.add(TUpdate::new(
                Events::Error,
                Value::ErrorValue(ErrorType::TransferConnectionError, e.to_string()),
            ));
            return;
        }
    };

    let result = Box::pin(send(
        wormhole,
        relay_hints,
        file_path.as_str(),
        file_name.as_str(),
        transit::Abilities::ALL,
        Rc::clone(&actions),
        cancel,
    ))
    .await;

    // magic-wormhole notifies the peer and returns Ok when cancelled
    if cancel.is_cancelled() {
        return;
    }

    if let Err(e) = result {
        let _ = actions.add(TUpdate::new(
            Events::Error,
            Value::ErrorValue(ErrorType::TransferError, e.to_string()),
        ));
        return;
    }

    let _ = actions.add(TUpdate::new(Events::Finished, Value::String(file_name)));
}

async fn send(
    wormhole: Wormhole,
    relay_hints: Vec<transit::RelayHint>,
    file_path: &str,
    file_name: &str,
    transit_abilities: transit::Abilities,
    actions: Rc<StreamSink<TUpdate>>,
    cancel: &CancelToken,
) -> Result<(), TransferError> {
    let transit_handler = gen_transit_handler(Rc::clone(&actions));
    let progress_handler = gen_progress_handler(Rc::clone(&actions));

    transfer::send_file_or_folder(
        wormhole,
        relay_hints,
        file_path,
        file_name,
        transit_abilities,
        transit_handler,
        progress_handler,
        cancel.future(),
    )
    .await?;
    Ok(())
}
