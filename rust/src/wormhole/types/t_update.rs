use super::{events::Events, value::Value};

pub struct TUpdate {
    pub event: Events,
    // Fully qualified: flutter_rust_bridge 2.13 maps bare `Value` to serde_json::Value.
    pub value: crate::wormhole::types::value::Value,
}

impl TUpdate {
    pub fn new(event: Events, value: Value) -> TUpdate {
        TUpdate { event, value }
    }
}
