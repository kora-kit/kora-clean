use brick_engine::sql::{Connection, params};
use brick_engine::{Command, CommandBus, CommandError, SharedStore, StorageError};

use super::count;

pub struct ReadStats;

#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct SessionStats {
    pub session_id: String,
    pub open: bool,
    pub reviewed: u32,
    pub kept: u32,
    pub skipped: u32,
    pub removed: u32,
    pub freed_bytes: i64,
    pub removed_unknown_size: u32,
}

#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Stats {
    pub reviewed: u32,
    pub kept: u32,
    pub skipped: u32,
    pub removed: u32,
    pub freed_bytes: i64,
    pub removed_unknown_size: u32,
    pub sessions: Vec<SessionStats>,
}

impl Command for ReadStats {
    const NAME: &'static str = "clean.stats.read";
    type Output = Stats;
}

pub fn register(bus: &mut CommandBus, store: &SharedStore) -> Result<(), CommandError> {
    let s = store.clone();
    bus.register(move |_: ReadStats| s.command::<ReadStats, _>(|store| read(store.connection())))?;
    Ok(())
}

fn read(connection: &Connection) -> Result<Stats, StorageError> {
    let mut statement = connection.prepare("SELECT id, state FROM clean_sessions ORDER BY created_at, id;")?;
    let sessions = statement
        .query_map([], |row| {
            Ok((row.get::<_, String>(0)?, row.get::<_, String>(1)? == "open"))
        })?
        .collect::<Result<Vec<_>, _>>()?;
    let mut stats = Stats::default();
    for (session_id, open) in sessions {
        let session = session_stats(connection, session_id, open)?;
        stats.reviewed = stats.reviewed.saturating_add(session.reviewed);
        stats.kept = stats.kept.saturating_add(session.kept);
        stats.skipped = stats.skipped.saturating_add(session.skipped);
        stats.removed = stats.removed.saturating_add(session.removed);
        stats.freed_bytes = stats.freed_bytes.saturating_add(session.freed_bytes);
        stats.removed_unknown_size = stats.removed_unknown_size.saturating_add(session.removed_unknown_size);
        stats.sessions.push(session);
    }
    Ok(stats)
}

fn session_stats(connection: &Connection, session_id: String, open: bool) -> Result<SessionStats, StorageError> {
    let (reviewed, kept, skipped) = connection.query_row(
        "SELECT COUNT(*), IFNULL(SUM(value = 'keep'), 0), IFNULL(SUM(value = 'skip'), 0) FROM clean_decisions d \
         WHERE d.session_id = ?1 AND d.superseded = 0 AND d.value <> 'undecided' AND d.sequence = \
         (SELECT MAX(e.sequence) FROM clean_decisions e WHERE e.session_id = d.session_id AND e.asset_id = d.asset_id \
         AND e.superseded = 0);",
        params![session_id],
        |row| Ok((row.get::<_, i64>(0)?, row.get::<_, i64>(1)?, row.get::<_, i64>(2)?)),
    )?;
    let (removed, freed_bytes, unknown) = connection.query_row(
        "SELECT COUNT(*), IFNULL(SUM(bi.size_at_preparation), 0), COUNT(*) - COUNT(bi.size_at_preparation) \
         FROM clean_batch_items bi JOIN clean_batches b ON b.id = bi.batch_id \
         WHERE b.session_id = ?1 AND bi.result = 'removed';",
        params![session_id],
        |row| Ok((row.get::<_, i64>(0)?, row.get::<_, i64>(1)?, row.get::<_, i64>(2)?)),
    )?;
    Ok(SessionStats {
        session_id,
        open,
        reviewed: count(reviewed),
        kept: count(kept),
        skipped: count(skipped),
        removed: count(removed),
        freed_bytes,
        removed_unknown_size: count(unknown),
    })
}
