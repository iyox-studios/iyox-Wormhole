use std::cmp::Ordering;
use std::collections::HashMap;
use std::future::Future;
use std::path::PathBuf;
use std::rc::Rc;
use std::sync::Mutex;

use flutter_rust_bridge::frb;
use futures::executor::block_on;
use futures::future::{pending, select, AbortHandle, Abortable, BoxFuture, Either, Shared};
use futures::FutureExt;
use magic_wormhole::rendezvous::DEFAULT_RENDEZVOUS_SERVER;
use magic_wormhole::transit;

use crate::frb_generated::StreamSink;
pub use crate::wormhole::types::error_types::ErrorType;
pub use crate::wormhole::types::events::Events;
pub use crate::wormhole::types::t_update::TUpdate;
pub use crate::wormhole::types::value::Value;
use crate::wormhole::{receive, send};

pub struct ServerConfig {
    pub rendezvous_url: String,
    pub transit_url: String,
}

/// Token passed from Dart to cancel an in-flight send or receive transfer.
#[frb(opaque)]
pub struct CancelToken {
    handle: AbortHandle,
    cancelled: Shared<BoxFuture<'static, ()>>,
}

impl CancelToken {
    #[frb(sync)]
    #[allow(clippy::new_without_default)]
    pub fn new() -> CancelToken {
        let (handle, registration) = AbortHandle::new_pair();
        let cancelled = Abortable::new(pending::<()>(), registration)
            .map(|_| ())
            .boxed()
            .shared();
        CancelToken { handle, cancelled }
    }

    #[frb(sync)]
    pub fn cancel(&self) {
        self.handle.abort();
    }

    pub(crate) fn is_cancelled(&self) -> bool {
        self.handle.is_aborted()
    }

    /// Future resolving when `cancel()` is invoked, suitable for magic-wormhole's cancel handler.
    pub(crate) fn future(&self) -> Shared<BoxFuture<'static, ()>> {
        self.cancelled.clone()
    }

    /// Run `future` until completion or cancellation; returns `None` if cancelled first.
    pub(crate) async fn guard<T>(&self, future: impl Future<Output = T>) -> Option<T> {
        futures::pin_mut!(future);
        match select(self.future(), future).await {
            Either::Left(_) => None,
            Either::Right((value, _)) => Some(value),
        }
    }
}

/// Keep a global temp file path reference
static TEMP_FILE_PATH: Mutex<Option<String>> = Mutex::new(None);

/// initialize backend api
#[frb(init)]
pub fn init() {
    flutter_rust_bridge::setup_default_user_utils();
}

#[frb(sync)]
pub fn init_backend(temp_file_path: String) {
    let mut guard = TEMP_FILE_PATH.lock().unwrap_or_else(|e| e.into_inner());
    *guard = Some(temp_file_path);
}

pub fn send_files(
    file_paths: Vec<String>,
    name: String,
    code_length: u8,
    server_config: ServerConfig,
    cancel: &CancelToken,
    actions: StreamSink<TUpdate>,
) {
    let actions = Rc::new(actions);

    match file_paths.len().cmp(&1) {
        Ordering::Less => {
            let _ = actions.add(TUpdate::new(
                Events::Error,
                Value::Error(ErrorType::InvalidFilename),
            ));
        }
        Ordering::Equal => {
            block_on(async {
                send::send_file(
                    name,
                    file_paths[0].to_string(),
                    code_length,
                    server_config,
                    actions,
                    cancel,
                )
                .await;
            });
        }
        Ordering::Greater => {
            let files: HashMap<String, String> = file_paths
                .iter()
                .map(|x| {
                    (
                        x.to_string(),
                        PathBuf::from(x)
                            .file_name()
                            .unwrap_or_default()
                            .to_str()
                            .unwrap_or_default()
                            .to_string(),
                    )
                })
                .collect();
            let temp_dir = TEMP_FILE_PATH
                .lock()
                .unwrap_or_else(|e| e.into_inner())
                .clone();
            let Some(temp_dir) = temp_dir else {
                let _ = actions.add(TUpdate::new(
                    Events::Error,
                    Value::ErrorValue(
                        ErrorType::ZipFileError,
                        "Temporary directory not initialized".to_string(),
                    ),
                ));
                return;
            };
            block_on(async {
                send::send_files(
                    name,
                    files,
                    code_length,
                    temp_dir,
                    server_config,
                    actions,
                    cancel,
                )
                .await;
            });
        }
    }
}

pub fn request_file(
    code: String,
    storage_folder: String,
    server_config: ServerConfig,
    cancel: &CancelToken,
    actions: StreamSink<TUpdate>,
) {
    block_on(async {
        receive::request_file(code, storage_folder, server_config, actions, cancel).await;
    });
}

#[frb(sync)]
pub fn default_rendezvous_url() -> String {
    DEFAULT_RENDEZVOUS_SERVER.to_string()
}

#[frb(sync)]
pub fn default_transit_url() -> String {
    transit::DEFAULT_RELAY_SERVER.to_string()
}
