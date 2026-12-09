use brick_engine::sql::{Connection, params};
use brick_engine::{Command, CommandBus, CommandError, SharedStore, StorageError};

use super::count;
use super::review::MAX_OFFSET_MINUTES;

const SECONDS_PER_DAY: i64 = 86_400;

pub(crate) const COUNTED_DECISION: &str = "superseded = 0 AND value IN ('keep', 'remove', 'skip')";

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct LocalClock {
    pub now_ms: i64,
    pub offset_minutes: i32,
}

impl LocalClock {
    pub(crate) fn offset_seconds(self) -> i64 {
        i64::from(self.offset_minutes.clamp(-MAX_OFFSET_MINUTES, MAX_OFFSET_MINUTES)) * 60
    }

    pub(crate) fn local_seconds(self) -> i64 {
        self.now_ms.div_euclid(1000).saturating_add(self.offset_seconds())
    }
}

pub struct ReadStats {
    pub clock: LocalClock,
}

#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct SessionStats {
    pub session_id: String,
    pub open: bool,
    pub reviewed: u32,
    pub kept: u32,
    pub skipped: u32,
    pub removed: u32,
    pub freed_bytes: i64,
    pub converted_bytes: i64,
    pub removed_unknown_size: u32,
}

#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct Streaks {
    pub current: u32,
    pub longest: u32,
}

#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Stats {
    pub reviewed: u32,
    pub kept: u32,
    pub skipped: u32,
    pub removed: u32,
    pub freed_bytes: i64,
    pub converted_bytes: i64,
    pub removed_unknown_size: u32,
    pub streaks: Streaks,
    pub sessions: Vec<SessionStats>,
}

impl Command for ReadStats {
    const NAME: &'static str = "clean.stats.read";
    type Output = Stats;
}

pub fn register(bus: &mut CommandBus, store: &SharedStore) -> Result<(), CommandError> {
    let s = store.clone();
    bus.register(move |command: ReadStats| s.command::<ReadStats, _>(|store| read(store.connection(), command.clock)))?;
    Ok(())
}

const CONVERTED: &str = "EXISTS (SELECT 1 FROM clean_conversions c WHERE c.asset_id = bi.asset_id \
     AND c.session_id = b.session_id AND c.state = 'written')";

pub(crate) fn read(connection: &Connection, clock: LocalClock) -> Result<Stats, StorageError> {
    let mut statement = connection.prepare("SELECT id, state FROM clean_sessions ORDER BY created_at, id;")?;
    let sessions = statement
        .query_map([], |row| {
            Ok((row.get::<_, String>(0)?, row.get::<_, String>(1)? == "open"))
        })?
        .collect::<Result<Vec<_>, _>>()?;
    let mut stats = Stats {
        streaks: streaks(connection, clock)?,
        ..Stats::default()
    };
    for (session_id, open) in sessions {
        let session = session_stats(connection, session_id, open)?;
        stats.reviewed = stats.reviewed.saturating_add(session.reviewed);
        stats.kept = stats.kept.saturating_add(session.kept);
        stats.skipped = stats.skipped.saturating_add(session.skipped);
        stats.removed = stats.removed.saturating_add(session.removed);
        stats.freed_bytes = stats.freed_bytes.saturating_add(session.freed_bytes);
        stats.converted_bytes = stats.converted_bytes.saturating_add(session.converted_bytes);
        stats.removed_unknown_size = stats.removed_unknown_size.saturating_add(session.removed_unknown_size);
        stats.sessions.push(session);
    }
    Ok(stats)
}

pub(crate) fn streaks(connection: &Connection, clock: LocalClock) -> Result<Streaks, StorageError> {
    let mut statement = connection.prepare(&format!(
        "SELECT DISTINCT (recorded_at + ?1) / {SECONDS_PER_DAY} AS day FROM clean_decisions \
         WHERE {COUNTED_DECISION} AND recorded_at >= 0 ORDER BY day;"
    ))?;
    let days = statement
        .query_map(params![clock.offset_seconds()], |row| row.get::<_, i64>(0))?
        .collect::<Result<Vec<_>, _>>()?;
    let today = clock.local_seconds().div_euclid(SECONDS_PER_DAY);
    let mut longest = 0_u32;
    let mut run = 0_u32;
    let mut previous: Option<i64> = None;
    for &day in &days {
        run = if previous == Some(day - 1) {
            run.saturating_add(1)
        } else {
            1
        };
        longest = longest.max(run);
        previous = Some(day);
    }
    let current = match previous {
        Some(last) if last == today || last == today - 1 => run,
        _ => 0,
    };
    Ok(Streaks { current, longest })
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
        &format!(
            "SELECT COUNT(*), IFNULL(SUM(CASE WHEN {CONVERTED} THEN 0 ELSE bi.size_at_preparation END), 0), \
             COUNT(*) - COUNT(bi.size_at_preparation) FROM clean_batch_items bi \
             JOIN clean_batches b ON b.id = bi.batch_id WHERE b.session_id = ?1 AND bi.result = 'removed';"
        ),
        params![session_id],
        |row| Ok((row.get::<_, i64>(0)?, row.get::<_, i64>(1)?, row.get::<_, i64>(2)?)),
    )?;
    let converted_bytes: i64 = connection.query_row(
        "SELECT IFNULL(SUM(MAX(IFNULL(bi.size_at_preparation, c.original_size) - c.new_size, 0)), 0) \
         FROM clean_batch_items bi JOIN clean_batches b ON b.id = bi.batch_id \
         JOIN clean_conversions c ON c.asset_id = bi.asset_id AND c.session_id = b.session_id \
         AND c.state = 'written' WHERE b.session_id = ?1 AND bi.result = 'removed';",
        params![session_id],
        |row| row.get(0),
    )?;
    Ok(SessionStats {
        session_id,
        open,
        reviewed: count(reviewed),
        kept: count(kept),
        skipped: count(skipped),
        removed: count(removed),
        freed_bytes,
        converted_bytes,
        removed_unknown_size: count(unknown),
    })
}
