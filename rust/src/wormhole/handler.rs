use std::cell::Cell;
use std::rc::Rc;
use std::time::{Duration, Instant};

use magic_wormhole::transit::{ConnectionType, TransitInfo};

use crate::api::{Events, TUpdate, Value};
use crate::frb_generated::StreamSink;
use crate::wormhole::types::value;

const PROGRESS_THROTTLE: Duration = Duration::from_millis(50);

/// generate new transithandler which callbacks connectiontype through streamsink
pub fn gen_transit_handler(actions: Rc<StreamSink<TUpdate>>) -> Box<dyn Fn(TransitInfo)> {
    let fnn = move |info: TransitInfo| {
        match info.conn_type {
            ConnectionType::Direct => {
                let _ = actions.add(TUpdate::new(
                    Events::ConnectionType,
                    Value::ConnectionType(
                        value::ConnectionType::Direct,
                        info.peer_addr.to_string(),
                    ),
                ));
            }
            ConnectionType::Relay { name: Some(n) } => {
                let _ = actions.add(TUpdate::new(
                    Events::ConnectionType,
                    Value::ConnectionType(value::ConnectionType::Relay, n),
                ));
            }
            ConnectionType::Relay { name: None } => {
                let _ = actions.add(TUpdate::new(
                    Events::ConnectionType,
                    Value::ConnectionType(
                        value::ConnectionType::Relay,
                        info.peer_addr.to_string(),
                    ),
                ));
            }
            _ => {}
        };
    };
    Box::new(fnn)
}

/// generate new progress handler to callback through streamsink (throttled to avoid UI rebuild storms)
pub fn gen_progress_handler(action: Rc<StreamSink<TUpdate>>) -> Box<dyn Fn(u64, u64)> {
    let last_emit: Cell<Option<Instant>> = Cell::new(None);
    let handler = move |received: u64, total: u64| {
        if received == 0 {
            let _ = action.add(TUpdate::new(Events::Total, Value::Int(total as i64)));
            let _ = action.add(TUpdate::new(Events::StartTransfer, Value::Int(-1)));
            last_emit.set(Some(Instant::now()));
            let _ = action.add(TUpdate::new(Events::Sent, Value::Int(0)));
            return;
        }

        let now = Instant::now();
        let should_emit = received >= total
            || last_emit
                .get()
                .map(|prev| now.duration_since(prev) >= PROGRESS_THROTTLE)
                .unwrap_or(true);

        if should_emit {
            last_emit.set(Some(now));
            let _ = action.add(TUpdate::new(Events::Sent, Value::Int(received as i64)));
        }
    };
    Box::new(handler)
}
