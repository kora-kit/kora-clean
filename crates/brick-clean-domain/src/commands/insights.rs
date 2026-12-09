use brick_engine::sql::{Connection, params};
use brick_engine::{Command, CommandBus, CommandError, ExportEnvelope, ExportError, SharedStore, StorageError};
use serde_json::{Map, Value, json};

use super::count;
use super::review::{ListMonths, MediaFilter, months};
use super::stats::{COUNTED_DECISION, LocalClock, read};

const EXPORT_KIND: &str = "brick-clean-export";
const EXPORT_FORMAT_VERSION: u32 = 1;

pub struct ReadWidgetSnapshot {
    pub clock: LocalClock,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct WidgetSnapshot {
    pub year: i32,
    pub month: u32,
    pub left: u32,
    pub reviewed: u32,
    pub current_streak: u32,
}

impl Command for ReadWidgetSnapshot {
    const NAME: &'static str = "clean.widget.snapshot";
    type Output = WidgetSnapshot;
}

pub struct ExportData {
    pub clock: LocalClock,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct ExportedData {
    pub json: String,
    pub byte_size: u64,
}

#[derive(Debug, Clone, PartialEq, Eq)]
#[non_exhaustive]
pub enum ExportRefusal {
    NotWritable,
}

impl Command for ExportData {
    const NAME: &'static str = "clean.data.export";
    type Output = Result<ExportedData, ExportRefusal>;
}

pub fn register(bus: &mut CommandBus, store: &SharedStore) -> Result<(), CommandError> {
    let s = store.clone();
    bus.register(move |command: ReadWidgetSnapshot| {
        s.command::<ReadWidgetSnapshot, _>(|store| snapshot(store.connection(), command.clock))
    })?;
    let s = store.clone();
    bus.register(move |command: ExportData| {
        s.command::<ExportData, _>(|store| store.transaction(|tx| export(tx, command.clock)))
    })?;
    Ok(())
}

fn snapshot(connection: &Connection, clock: LocalClock) -> Result<WidgetSnapshot, StorageError> {
    let (year, month): (i32, u32) = connection.query_row(
        "SELECT CAST(strftime('%Y', ?1, 'unixepoch') AS INTEGER), CAST(strftime('%m', ?1, 'unixepoch') AS INTEGER);",
        params![clock.local_seconds()],
        |row| Ok((row.get(0)?, row.get(1)?)),
    )?;
    let listed = months(
        connection,
        &ListMonths {
            filter: MediaFilter::All,
            offset_minutes: clock.offset_minutes,
        },
    )?;
    let left = listed
        .ok()
        .and_then(|counts| counts.into_iter().find(|c| c.year == year && c.month == month))
        .map_or(0, |c| c.left);
    let reviewed: i64 = connection.query_row(
        &format!(
            "SELECT COUNT(DISTINCT asset_id) FROM clean_decisions WHERE {COUNTED_DECISION} \
             AND strftime('%Y-%m', recorded_at + ?1, 'unixepoch') = printf('%04d-%02d', ?2, ?3);"
        ),
        params![clock.offset_seconds(), year, month],
        |row| row.get(0),
    )?;
    Ok(WidgetSnapshot {
        year,
        month,
        left,
        reviewed: count(reviewed),
        current_streak: super::stats::streaks(connection, clock)?.current,
    })
}

fn export(connection: &Connection, clock: LocalClock) -> Result<Result<ExportedData, ExportRefusal>, StorageError> {
    let stats = read(connection, clock)?;
    let payload = json!({
        "format": EXPORT_KIND,
        "format_version": EXPORT_FORMAT_VERSION,
        "app_version": env!("CARGO_PKG_VERSION"),
        "written_at_ms": clock.now_ms,
        "sessions": rows(connection, SESSIONS, &["id", "queue", "media_filter", "created_at_s", "state"])?,
        "decisions": rows(connection, DECISIONS, &[
            "session_id", "sequence", "asset_id", "value", "recorded_at_s", "undone", "action_id",
        ])?,
        "batches": rows(connection, BATCHES, &[
            "id", "session_id", "created_at_s", "state", "outcome", "settled_at_s", "requested_size",
        ])?,
        "batch_items": rows(connection, BATCH_ITEMS, &["batch_id", "asset_id", "ordinal", "byte_size", "result"])?,
        "protect_marks": rows(connection, PROTECT_MARKS, &["asset_id", "created_at_s"])?,
        "conversions": rows(connection, CONVERSIONS, &[
            "id", "session_id", "asset_id", "kind", "state", "original_size", "estimated_size", "new_size", "failure",
            "created_at_s", "recorded_at_s",
        ])?,
        "burst_frames": rows(connection, BURST_FRAMES, &["asset_id", "burst_asset_id", "available"])?,
        "totals": {
            "reviewed": stats.reviewed,
            "kept": stats.kept,
            "skipped": stats.skipped,
            "removed": stats.removed,
            "freed_bytes": stats.freed_bytes,
            "converted_bytes": stats.converted_bytes,
            "removed_unknown_size": stats.removed_unknown_size,
            "current_streak": stats.streaks.current,
            "longest_streak": stats.streaks.longest,
        },
    });
    Ok(ExportEnvelope::new(EXPORT_KIND, payload)
        .to_json()
        .map(|json| ExportedData {
            byte_size: u64::try_from(json.len()).unwrap_or(u64::MAX),
            json,
        })
        .map_err(|_: ExportError| ExportRefusal::NotWritable))
}

const SESSIONS: &str = "SELECT id, CASE WHEN queue_kind = 'list' THEN \
     CASE WHEN instr(queue_arg, ':') > 0 THEN substr(queue_arg, 1, instr(queue_arg, ':') - 1) ELSE queue_arg END \
     ELSE queue_kind END, media_filter, created_at, state FROM clean_sessions ORDER BY created_at, id;";

const DECISIONS: &str = "SELECT session_id, sequence, asset_id, value, recorded_at, superseded = 1, action_id \
     FROM clean_decisions ORDER BY session_id, sequence;";

const BATCHES: &str = "SELECT id, session_id, created_at, state, outcome, settled_at, requested_size \
     FROM clean_batches ORDER BY created_at, id;";

const BATCH_ITEMS: &str = "SELECT batch_id, asset_id, ordinal, size_at_preparation, result FROM clean_batch_items \
     ORDER BY batch_id, ordinal;";

const CONVERSIONS: &str = "SELECT id, session_id, asset_id, kind, state, original_size, estimated_size, new_size, \
     failure, created_at, recorded_at FROM clean_conversions WHERE state <> 'planned' ORDER BY created_at, id;";

const BURST_FRAMES: &str = "SELECT id, frame_of, available FROM clean_assets WHERE frame_of IS NOT NULL \
     ORDER BY frame_of, id;";

const PROTECT_MARKS: &str = "SELECT asset_id, created_at FROM clean_protect_marks ORDER BY created_at, asset_id;";

fn rows(connection: &Connection, sql: &str, names: &[&str]) -> Result<Value, StorageError> {
    let mut statement = connection.prepare(sql)?;
    let rows = statement
        .query_map([], |row| {
            let mut object = Map::new();
            for (index, name) in names.iter().enumerate() {
                let value = match row.get_ref(index)? {
                    brick_engine::sql::types::ValueRef::Integer(n) => {
                        if name.starts_with("undone") {
                            Value::Bool(n != 0)
                        } else {
                            Value::from(n)
                        }
                    }
                    brick_engine::sql::types::ValueRef::Text(text) => {
                        Value::from(String::from_utf8_lossy(text).into_owned())
                    }
                    _ => Value::Null,
                };
                object.insert((*name).to_owned(), value);
            }
            Ok(Value::Object(object))
        })?
        .collect::<Result<Vec<_>, _>>()?;
    Ok(Value::Array(rows))
}
