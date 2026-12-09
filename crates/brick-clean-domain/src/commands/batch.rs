use std::collections::HashSet;

use brick_engine::sql::{Connection, OptionalExtension, params};
use brick_engine::{Command, CommandBus, CommandError, SharedStore, StorageError};
use uuid::Uuid;

use super::review::{ReviewRefusal, open_session, pending_batch, tray_items};
use super::{count, now};

const MAX_REPORTED_IDS: usize = 100_000;

pub struct PrepareBatch {
    pub session_id: String,
    pub per_request_limit: Option<u32>,
    pub batch_size: Option<u32>,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PreparedBatch {
    pub batch_id: String,
    pub platform_ids: Vec<String>,
    pub count: u32,
    pub known_bytes: i64,
    pub unknown_size_count: u32,
    pub requests: u32,
    pub left_count: u32,
    pub left_known_bytes: i64,
}

impl Command for PrepareBatch {
    const NAME: &'static str = "clean.batch.prepare";
    type Output = Result<PreparedBatch, ReviewRefusal>;
}

pub struct SettleBatch {
    pub batch_id: String,
    pub gone_platform_ids: Vec<String>,
    pub failed: bool,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum BatchOutcome {
    AllRemoved,
    SomeRemoved,
    Cancelled,
    Failed,
}

impl BatchOutcome {
    fn as_sql(self) -> &'static str {
        match self {
            Self::AllRemoved => "all_removed",
            Self::SomeRemoved => "some_removed",
            Self::Cancelled => "cancelled",
            Self::Failed => "failed",
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct BatchResult {
    pub outcome: BatchOutcome,
    pub removed: u32,
    pub still_present: u32,
    pub dropped_unavailable: u32,
    pub freed_bytes: i64,
    pub removed_unknown_size: u32,
}

impl Command for SettleBatch {
    const NAME: &'static str = "clean.batch.settle";
    type Output = Result<BatchResult, ReviewRefusal>;
}

pub struct ListPendingBatches;

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct PendingBatch {
    pub batch_id: String,
    pub session_id: String,
    pub platform_ids: Vec<String>,
}

impl Command for ListPendingBatches {
    const NAME: &'static str = "clean.batch.pending";
    type Output = Vec<PendingBatch>;
}

pub fn register(bus: &mut CommandBus, store: &SharedStore) -> Result<(), CommandError> {
    let s = store.clone();
    bus.register(move |command: PrepareBatch| {
        s.command::<PrepareBatch, _>(|store| store.transaction(|tx| prepare(tx, &command)))
    })?;
    let s = store.clone();
    bus.register(move |command: SettleBatch| {
        if command.gone_platform_ids.len() > MAX_REPORTED_IDS {
            return Ok(Err(ReviewRefusal::InvalidReport));
        }
        s.command::<SettleBatch, _>(|store| store.transaction(|tx| settle(tx, &command)))
    })?;
    let s = store.clone();
    bus.register(move |_: ListPendingBatches| {
        s.command::<ListPendingBatches, _>(|store| list_pending(store.connection()))
    })?;
    Ok(())
}

fn prepare(
    connection: &Connection,
    command: &PrepareBatch,
) -> Result<Result<PreparedBatch, ReviewRefusal>, StorageError> {
    if command.per_request_limit == Some(0) {
        return Ok(Err(ReviewRefusal::InvalidRequestLimit));
    }
    if command.batch_size == Some(0) {
        return Ok(Err(ReviewRefusal::InvalidBatchSize));
    }
    if let Err(refusal) = open_session(connection, &command.session_id)? {
        return Ok(Err(refusal));
    }
    if pending_batch(connection, &command.session_id)?.is_some() {
        return Ok(Err(ReviewRefusal::BatchAlreadyPending));
    }
    let mut items = tray_items(connection, &command.session_id)?;
    if items.is_empty() {
        return Ok(Err(ReviewRefusal::EmptyTray));
    }
    let take = command.batch_size.map_or(items.len(), |size| {
        usize::try_from(size).unwrap_or(usize::MAX).min(items.len())
    });
    let left = items.split_off(take);
    let batch_id = Uuid::now_v7().to_string();
    connection.execute(
        "INSERT INTO clean_batches (id, session_id, created_at, sequence_cutoff, state, outcome, settled_at, \
         requested_size) VALUES (?1, ?2, ?3, (SELECT IFNULL(MAX(sequence), 0) FROM clean_decisions WHERE session_id = ?2), \
         'pending', NULL, NULL, ?4);",
        params![batch_id, command.session_id, now(), command.batch_size],
    )?;
    for (ordinal, item) in items.iter().enumerate() {
        connection.execute(
            "INSERT INTO clean_batch_items (batch_id, asset_id, ordinal, size_at_preparation, result) \
             VALUES (?1, ?2, ?3, ?4, NULL);",
            params![
                batch_id,
                item.asset_id,
                i64::try_from(ordinal).unwrap_or(i64::MAX),
                item.byte_size
            ],
        )?;
    }
    let total = u32::try_from(items.len()).unwrap_or(u32::MAX);
    let requests = command.per_request_limit.map_or(1, |limit| total.div_ceil(limit));
    Ok(Ok(PreparedBatch {
        batch_id,
        count: total,
        known_bytes: items.iter().filter_map(|item| item.byte_size).sum(),
        unknown_size_count: count(items.iter().filter(|item| item.byte_size.is_none()).count() as i64),
        requests,
        left_count: count(left.len() as i64),
        left_known_bytes: left.iter().filter_map(|item| item.byte_size).sum(),
        platform_ids: items.into_iter().map(|item| item.platform_id).collect(),
    }))
}

struct BatchItem {
    asset_id: String,
    platform_id: String,
    available: bool,
    size: Option<i64>,
}

fn batch_items(connection: &Connection, batch_id: &str) -> Result<Vec<BatchItem>, StorageError> {
    let mut statement = connection.prepare(
        "SELECT a.id, a.platform_id, a.available, bi.size_at_preparation FROM clean_batch_items bi \
         JOIN clean_assets a ON a.id = bi.asset_id WHERE bi.batch_id = ?1 ORDER BY bi.ordinal;",
    )?;
    let items = statement
        .query_map(params![batch_id], |row| {
            Ok(BatchItem {
                asset_id: row.get(0)?,
                platform_id: row.get(1)?,
                available: row.get(2)?,
                size: row.get(3)?,
            })
        })?
        .collect::<Result<Vec<_>, _>>()?;
    Ok(items)
}

fn settle(connection: &Connection, command: &SettleBatch) -> Result<Result<BatchResult, ReviewRefusal>, StorageError> {
    let state: Option<String> = connection
        .query_row(
            "SELECT state FROM clean_batches WHERE id = ?1;",
            params![command.batch_id],
            |row| row.get(0),
        )
        .optional()?;
    match state.as_deref() {
        None => return Ok(Err(ReviewRefusal::UnknownBatch)),
        Some("pending") => {}
        Some(_) => return Ok(Err(ReviewRefusal::AlreadySettled)),
    }
    let gone: HashSet<&str> = command.gone_platform_ids.iter().map(String::as_str).collect();
    let items = batch_items(connection, &command.batch_id)?;
    let mut result = BatchResult {
        outcome: BatchOutcome::Cancelled,
        removed: 0,
        still_present: 0,
        dropped_unavailable: 0,
        freed_bytes: 0,
        removed_unknown_size: 0,
    };
    for item in &items {
        let outcome = if gone.contains(item.platform_id.as_str()) {
            result.removed += 1;
            match item.size {
                Some(size) => result.freed_bytes += size,
                None => result.removed_unknown_size += 1,
            }
            connection.execute(
                "UPDATE clean_assets SET available = 0 WHERE id = ?1 OR frame_of = ?1;",
                params![item.asset_id],
            )?;
            "removed"
        } else if item.available {
            result.still_present += 1;
            "still_present"
        } else {
            result.dropped_unavailable += 1;
            "dropped_unavailable"
        };
        connection.execute(
            "UPDATE clean_batch_items SET result = ?3 WHERE batch_id = ?1 AND asset_id = ?2;",
            params![command.batch_id, item.asset_id, outcome],
        )?;
    }
    result.outcome = match (result.removed, command.failed) {
        (0, true) => BatchOutcome::Failed,
        (0, false) => BatchOutcome::Cancelled,
        (removed, _) if removed as usize == items.len() => BatchOutcome::AllRemoved,
        _ => BatchOutcome::SomeRemoved,
    };
    connection.execute(
        "UPDATE clean_batches SET state = 'settled', outcome = ?2, settled_at = ?3 WHERE id = ?1;",
        params![command.batch_id, result.outcome.as_sql(), now()],
    )?;
    Ok(Ok(result))
}

fn list_pending(connection: &Connection) -> Result<Vec<PendingBatch>, StorageError> {
    let mut statement = connection
        .prepare("SELECT id, session_id FROM clean_batches WHERE state = 'pending' ORDER BY created_at, id;")?;
    let batches = statement
        .query_map([], |row| Ok((row.get::<_, String>(0)?, row.get::<_, String>(1)?)))?
        .collect::<Result<Vec<_>, _>>()?;
    batches
        .into_iter()
        .map(|(batch_id, session_id)| {
            let platform_ids = batch_items(connection, &batch_id)?
                .into_iter()
                .map(|item| item.platform_id)
                .collect();
            Ok(PendingBatch {
                batch_id,
                session_id,
                platform_ids,
            })
        })
        .collect()
}
