use brick_engine::sql::types::Type;
use brick_engine::sql::{Connection, OptionalExtension, Row, params};
use brick_engine::{Command, CommandBus, CommandError, SharedStore, StorageError};
use uuid::Uuid;

use super::library::{CompoundKind, MediaKind};
use super::{count, now};

const NEXT_ITEMS: i64 = 3;
pub const LARGE_VIDEO_BYTES: i64 = 100_000_000;
pub const MAX_BULK_ITEMS: usize = 1_000;
const MAX_ALBUM_ITEMS: usize = 500_000;
const MAX_ALBUM_ID_BYTES: usize = 512;
pub(crate) const MAX_OFFSET_MINUTES: i32 = 18 * 60;

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum QueueKind {
    Newest,
    Oldest,
    Largest,
    Month {
        start_ms: i64,
        end_ms: i64,
    },
    ScreenCaptures,
    LargeVideos,
    Identical,
    ThisDay {
        month: u32,
        day: u32,
        year: i32,
        offset_minutes: i32,
    },
    Album {
        album_id: String,
    },
    SetAside,
    LookAlike,
    ScreenLookAlike,
    VideoLookAlike,
    SoftShots,
}

const SOFT_SHOTS: &str = "AND a.favourite = 0 AND a.id IN (WITH s AS (SELECT f.asset_id, f.score \
     FROM clean_fingerprints f JOIN clean_assets b ON b.id = f.asset_id WHERE f.kind = 'sharpness' \
     AND f.version = 1 AND f.state = 'done' AND f.source_captured_at = b.captured_at \
     AND f.source_size IS b.byte_size AND b.available = 1 AND b.media_kind = 'photo' AND b.screen_capture = 0), \
     r AS (SELECT asset_id, score, ROW_NUMBER() OVER (ORDER BY score, asset_id) AS n, COUNT(*) OVER () AS total \
     FROM s), m AS (SELECT score FROM r WHERE n = (total + 1) / 2) \
     SELECT r.asset_id FROM r, m WHERE r.n <= (r.total * 5 + 99) / 100 AND r.score < m.score / 2)";

const SOFT_ORDER: &str = "(SELECT f.score FROM clean_fingerprints f WHERE f.asset_id = a.id \
     AND f.kind = 'sharpness' AND f.version = 1), a.id";

fn group_members(list_kind: &str, prefix: &str) -> String {
    format!(
        "AND a.id IN (SELECT m.asset_id FROM clean_group_members m JOIN clean_groups g ON g.id = m.group_id \
         WHERE g.list_kind = '{list_kind}' AND g.state = 'open' AND g.signature LIKE '{prefix}%')"
    )
}

impl QueueKind {
    pub(crate) fn to_sql(&self) -> (&'static str, String) {
        match self {
            Self::Newest => ("newest", String::new()),
            Self::Oldest => ("oldest", String::new()),
            Self::Largest => ("largest", String::new()),
            Self::Month { start_ms, end_ms } => ("month", format!("{start_ms}:{end_ms}")),
            Self::ScreenCaptures => ("list", "screen_captures".to_owned()),
            Self::LargeVideos => ("list", "large_videos".to_owned()),
            Self::Identical => ("list", "identical".to_owned()),
            Self::ThisDay {
                month,
                day,
                year,
                offset_minutes,
            } => ("list", format!("this_day:{month}:{day}:{year}:{offset_minutes}")),
            Self::Album { album_id } => ("list", format!("album:{album_id}")),
            Self::SetAside => ("list", "set_aside".to_owned()),
            Self::LookAlike => ("list", "look_alike".to_owned()),
            Self::ScreenLookAlike => ("list", "screen_look_alike".to_owned()),
            Self::VideoLookAlike => ("list", "video_look_alike".to_owned()),
            Self::SoftShots => ("list", "soft_shots".to_owned()),
        }
    }

    fn valid(&self) -> bool {
        match self {
            Self::Month { start_ms, end_ms } => start_ms < end_ms,
            Self::ThisDay {
                month,
                day,
                offset_minutes,
                ..
            } => (1..=12).contains(month) && (1..=31).contains(day) && offset_minutes.abs() <= MAX_OFFSET_MINUTES,
            Self::Album { album_id } => !album_id.is_empty() && album_id.len() <= MAX_ALBUM_ID_BYTES,
            _ => true,
        }
    }

    fn this_day_from(arg: &str) -> Option<Self> {
        let mut parts = arg.split(':');
        let queue = Self::ThisDay {
            month: parts.next()?.parse().ok()?,
            day: parts.next()?.parse().ok()?,
            year: parts.next()?.parse().ok()?,
            offset_minutes: parts.next()?.parse().ok()?,
        };
        parts.next().is_none().then_some(queue)
    }

    fn from_sql(kind: &str, arg: &str) -> Option<Self> {
        match kind {
            "newest" => Some(Self::Newest),
            "oldest" => Some(Self::Oldest),
            "largest" => Some(Self::Largest),
            "list" => match arg {
                "screen_captures" => Some(Self::ScreenCaptures),
                "large_videos" => Some(Self::LargeVideos),
                "identical" => Some(Self::Identical),
                "set_aside" => Some(Self::SetAside),
                "look_alike" => Some(Self::LookAlike),
                "screen_look_alike" => Some(Self::ScreenLookAlike),
                "video_look_alike" => Some(Self::VideoLookAlike),
                "soft_shots" => Some(Self::SoftShots),
                _ => {
                    if let Some(rest) = arg.strip_prefix("this_day:") {
                        Self::this_day_from(rest)
                    } else {
                        arg.strip_prefix("album:").map(|album_id| Self::Album {
                            album_id: album_id.to_owned(),
                        })
                    }
                }
            },
            "month" => {
                let (start, end) = arg.split_once(':')?;
                Some(Self::Month {
                    start_ms: start.parse().ok()?,
                    end_ms: end.parse().ok()?,
                })
            }
            _ => None,
        }
    }

    fn range(&self) -> (i64, i64) {
        match *self {
            Self::Month { start_ms, end_ms } => (start_ms, end_ms),
            _ => (i64::MIN, i64::MAX),
        }
    }

    fn order(&self) -> String {
        match self {
            Self::Newest | Self::Identical | Self::LookAlike | Self::ScreenLookAlike | Self::VideoLookAlike => {
                "a.captured_at DESC, a.id".to_owned()
            }
            Self::SoftShots => SOFT_ORDER.to_owned(),
            Self::Oldest | Self::ScreenCaptures | Self::Month { .. } | Self::ThisDay { .. } => {
                "a.captured_at ASC, a.id".to_owned()
            }
            Self::Largest | Self::LargeVideos => {
                "a.byte_size IS NULL, a.byte_size DESC, a.captured_at DESC, a.id".to_owned()
            }
            Self::Album { .. } => "(SELECT m.ordinal FROM clean_album_members m WHERE m.session_id = ?1 \
                 AND m.asset_id = a.id), a.id"
                .to_owned(),
            Self::SetAside => format!("({LATEST_ELSEWHERE_AT}), a.id"),
        }
    }

    fn clause(&self) -> String {
        match self {
            Self::ScreenCaptures => {
                "AND a.screen_capture = 1 AND a.media_kind = 'photo' AND a.favourite = 0".to_owned()
            }
            Self::LargeVideos => format!(
                "AND a.media_kind = 'video' AND a.favourite = 0 \
                 AND (a.byte_size IS NULL OR a.byte_size >= {LARGE_VIDEO_BYTES})"
            ),
            Self::ThisDay {
                month,
                day,
                year,
                offset_minutes,
            } => {
                let local = format!("a.captured_at / 1000 + {} * 60", i64::from(*offset_minutes));
                format!(
                    "AND strftime('%m-%d', {local}, 'unixepoch') = '{month:02}-{day:02}' \
                     AND CAST(strftime('%Y', {local}, 'unixepoch') AS INTEGER) < {year}"
                )
            }
            Self::Album { .. } => {
                "AND a.id IN (SELECT m.asset_id FROM clean_album_members m WHERE m.session_id = ?1)".to_owned()
            }
            Self::SetAside => format!("AND ({LATEST_ELSEWHERE}) = 'skip'"),
            Self::Identical => "AND a.id IN (SELECT m.asset_id FROM clean_group_members m JOIN clean_groups g \
                 ON g.id = m.group_id WHERE g.list_kind = 'identical' AND g.state = 'open')"
                .to_owned(),
            Self::LookAlike => group_members("look_alike", "photo:"),
            Self::ScreenLookAlike => group_members("look_alike", "screen:"),
            Self::VideoLookAlike => group_members("look_alike", "video:"),
            Self::SoftShots => SOFT_SHOTS.to_owned(),
            _ => String::new(),
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum MediaFilter {
    All,
    Photos,
    Videos,
}

impl MediaFilter {
    fn as_sql(self) -> &'static str {
        match self {
            Self::All => "all",
            Self::Photos => "photos",
            Self::Videos => "videos",
        }
    }

    fn from_sql(value: &str) -> Option<Self> {
        [Self::All, Self::Photos, Self::Videos]
            .into_iter()
            .find(|filter| filter.as_sql() == value)
    }

    fn clause(self) -> &'static str {
        match self {
            Self::All => "",
            Self::Photos => "AND a.media_kind = 'photo'",
            Self::Videos => "AND a.media_kind = 'video'",
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum DecisionValue {
    Keep,
    Remove,
    Skip,
    Undecided,
}

impl DecisionValue {
    pub(crate) fn as_sql(self) -> &'static str {
        match self {
            Self::Keep => "keep",
            Self::Remove => "remove",
            Self::Skip => "skip",
            Self::Undecided => "undecided",
        }
    }

    fn from_sql(value: &str) -> Option<Self> {
        [Self::Keep, Self::Remove, Self::Skip, Self::Undecided]
            .into_iter()
            .find(|decision| decision.as_sql() == value)
    }
}

#[derive(Debug, Clone, PartialEq)]
pub struct QueueItem {
    pub asset_id: String,
    pub platform_id: String,
    pub media_kind: MediaKind,
    pub compound_kind: CompoundKind,
    pub part_count: i64,
    pub captured_at_ms: i64,
    pub pixel_width: i64,
    pub pixel_height: i64,
    pub duration_seconds: Option<f64>,
    pub byte_size: Option<i64>,
    pub on_device: bool,
    pub screen_capture: bool,
    pub favourite: bool,
    pub protected: bool,
}

#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct TraySummary {
    pub count: u32,
    pub known_bytes: i64,
    pub unknown_size_count: u32,
    pub unavailable_count: u32,
    pub covered_frames: u32,
}

#[derive(Debug, Clone, PartialEq)]
pub struct SessionSnapshot {
    pub session_id: String,
    pub queue: QueueKind,
    pub filter: MediaFilter,
    pub position: u32,
    pub next: Vec<QueueItem>,
    pub remaining: u32,
    pub tray: TraySummary,
    pub can_undo: bool,
    pub pending_batch: Option<String>,
}

#[derive(Debug, Clone, PartialEq)]
pub struct UndoOutcome {
    pub item: QueueItem,
    pub restored: DecisionValue,
    pub reversed: u32,
    pub snapshot: SessionSnapshot,
}

#[derive(Debug, Clone, PartialEq, Eq)]
#[non_exhaustive]
pub enum ReviewRefusal {
    EmptyQueue,
    InvalidQueue,
    SessionNotFound,
    SessionClosed,
    BatchPending,
    UnknownItem,
    ItemUnavailable,
    ItemLocked,
    NothingToUndo,
    EmptyTray,
    BatchAlreadyPending,
    InvalidRequestLimit,
    UnknownBatch,
    AlreadySettled,
    InvalidReport,
    AlbumNotFound,
    InvalidAlbum,
    TooManyItems,
    UnknownItems(u32),
    ItemsLocked(u32),
    InvalidBatchSize,
}

pub struct StartSession {
    pub queue: QueueKind,
    pub filter: MediaFilter,
    pub album_members: Vec<String>,
}

impl Command for StartSession {
    const NAME: &'static str = "clean.session.start";
    type Output = Result<SessionSnapshot, ReviewRefusal>;
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum AlbumUpdate {
    Unchanged,
    Members(Vec<String>),
    Gone,
}

pub struct ResumeSession {
    pub session_id: String,
    pub album: AlbumUpdate,
}

impl Command for ResumeSession {
    const NAME: &'static str = "clean.session.resume";
    type Output = Result<SessionSnapshot, ReviewRefusal>;
}

pub struct CloseSession {
    pub session_id: String,
}

impl Command for CloseSession {
    const NAME: &'static str = "clean.session.close";
    type Output = Result<(), ReviewRefusal>;
}

pub struct RecordDecision {
    pub session_id: String,
    pub asset_id: String,
    pub value: DecisionValue,
}

impl Command for RecordDecision {
    const NAME: &'static str = "clean.decision.record";
    type Output = Result<SessionSnapshot, ReviewRefusal>;
}

pub struct RecordDecisions {
    pub session_id: String,
    pub asset_ids: Vec<String>,
    pub value: DecisionValue,
}

#[derive(Debug, Clone, PartialEq)]
pub struct BulkOutcome {
    pub action_id: String,
    pub dropped_unavailable: u32,
    pub snapshot: SessionSnapshot,
}

impl Command for RecordDecisions {
    const NAME: &'static str = "clean.decision.record_many";
    type Output = Result<BulkOutcome, ReviewRefusal>;
}

pub struct ListQueue {
    pub session_id: String,
}

impl Command for ListQueue {
    const NAME: &'static str = "clean.queue.list";
    type Output = Result<Vec<QueueItem>, ReviewRefusal>;
}

pub struct ListMonths {
    pub filter: MediaFilter,
    pub offset_minutes: i32,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct MonthCount {
    pub year: i32,
    pub month: u32,
    pub left: u32,
}

impl Command for ListMonths {
    const NAME: &'static str = "clean.month.list";
    type Output = Result<Vec<MonthCount>, ReviewRefusal>;
}

pub struct UndoDecision {
    pub session_id: String,
}

impl Command for UndoDecision {
    const NAME: &'static str = "clean.decision.undo";
    type Output = Result<UndoOutcome, ReviewRefusal>;
}

pub struct ListTray {
    pub session_id: String,
}

impl Command for ListTray {
    const NAME: &'static str = "clean.tray.list";
    type Output = Result<Vec<QueueItem>, ReviewRefusal>;
}

pub fn register(bus: &mut CommandBus, store: &SharedStore) -> Result<(), CommandError> {
    let s = store.clone();
    bus.register(move |command: StartSession| {
        s.command::<StartSession, _>(|store| store.transaction(|tx| start(tx, &command)))
    })?;
    let s = store.clone();
    bus.register(move |command: ResumeSession| {
        s.command::<ResumeSession, _>(|store| store.transaction(|tx| resume(tx, &command)))
    })?;
    let s = store.clone();
    bus.register(move |command: CloseSession| {
        s.command::<CloseSession, _>(|store| store.transaction(|tx| close(tx, &command.session_id)))
    })?;
    let s = store.clone();
    bus.register(move |command: RecordDecision| {
        s.command::<RecordDecision, _>(|store| store.transaction(|tx| record(tx, &command)))
    })?;
    let s = store.clone();
    bus.register(move |command: RecordDecisions| {
        s.command::<RecordDecisions, _>(|store| store.transaction(|tx| record_many(tx, &command)))
    })?;
    let s = store.clone();
    bus.register(move |command: ListQueue| {
        s.command::<ListQueue, _>(|store| {
            let connection = store.connection();
            Ok(match open_session(connection, &command.session_id)? {
                Ok((queue, filter)) => Ok(queue_all(connection, &command.session_id, &queue, filter)?),
                Err(refusal) => Err(refusal),
            })
        })
    })?;
    let s = store.clone();
    bus.register(move |command: ListMonths| s.command::<ListMonths, _>(|store| months(store.connection(), &command)))?;
    let s = store.clone();
    bus.register(move |command: UndoDecision| {
        s.command::<UndoDecision, _>(|store| store.transaction(|tx| undo(tx, &command.session_id)))
    })?;
    let s = store.clone();
    bus.register(move |command: ListTray| {
        s.command::<ListTray, _>(|store| {
            let connection = store.connection();
            Ok(match open_session(connection, &command.session_id)? {
                Ok(_) => Ok(tray_items(connection, &command.session_id)?),
                Err(refusal) => Err(refusal),
            })
        })
    })?;
    Ok(())
}

pub(crate) const ITEM_COLUMNS: &str = "a.id, a.platform_id, a.media_kind, a.compound_kind, a.part_count, a.captured_at, \
     a.pixel_width, a.pixel_height, a.duration_ms, a.byte_size, a.on_device, a.screen_capture, a.favourite, \
     EXISTS (SELECT 1 FROM clean_protect_marks p WHERE p.asset_id = a.id)";

const LATEST_ELSEWHERE: &str = "SELECT d.value FROM clean_decisions d WHERE d.asset_id = a.id AND d.superseded = 0 \
     AND d.session_id <> ?1 ORDER BY d.recorded_at DESC, d.rowid DESC LIMIT 1";

const LATEST_ELSEWHERE_AT: &str = "SELECT d.recorded_at FROM clean_decisions d WHERE d.asset_id = a.id \
     AND d.superseded = 0 AND d.session_id <> ?1 ORDER BY d.recorded_at DESC, d.rowid DESC LIMIT 1";

pub(crate) const NOT_PROTECTED: &str = "NOT EXISTS (SELECT 1 FROM clean_protect_marks p WHERE p.asset_id = a.id)";

const CURRENT_IN_SESSION: &str = "(SELECT d.value FROM clean_decisions d WHERE d.session_id = ?1 AND d.asset_id = a.id \
     AND d.superseded = 0 ORDER BY d.sequence DESC LIMIT 1)";

const IN_PENDING_BATCH: &str = "EXISTS (SELECT 1 FROM clean_batch_items bi JOIN clean_batches b ON b.id = bi.batch_id \
     WHERE b.state = 'pending' AND bi.asset_id = a.id)";

fn conversion(column: usize) -> brick_engine::sql::Error {
    brick_engine::sql::Error::FromSqlConversionFailure(column, Type::Text, "unexpected stored value".into())
}

pub(crate) fn item_from_row(row: &Row<'_>) -> Result<QueueItem, brick_engine::sql::Error> {
    let media: String = row.get(2)?;
    let compound: String = row.get(3)?;
    let duration_ms: Option<i64> = row.get(8)?;
    Ok(QueueItem {
        asset_id: row.get(0)?,
        platform_id: row.get(1)?,
        media_kind: MediaKind::from_sql(&media).ok_or_else(|| conversion(2))?,
        compound_kind: CompoundKind::from_sql(&compound).ok_or_else(|| conversion(3))?,
        part_count: row.get(4)?,
        captured_at_ms: row.get(5)?,
        pixel_width: row.get(6)?,
        pixel_height: row.get(7)?,
        duration_seconds: duration_ms.map(|ms| ms as f64 / 1000.0),
        byte_size: row.get(9)?,
        on_device: row.get(10)?,
        screen_capture: row.get(11)?,
        favourite: row.get(12)?,
        protected: row.get(13)?,
    })
}

const DECIDED_ELSEWHERE: &str = "EXISTS (SELECT 1 FROM clean_sessions s WHERE s.state = 'open' AND s.id <> ?1 AND \
     (SELECT d.value FROM clean_decisions d WHERE d.session_id = s.id AND d.asset_id = a.id AND d.superseded = 0 \
     ORDER BY d.sequence DESC LIMIT 1) IN ('keep', 'remove'))";

fn queue_source(queue: &QueueKind, filter: MediaFilter) -> String {
    format!(
        "FROM clean_assets a WHERE a.available = 1 AND a.frame_of IS NULL {filter} {list} AND a.captured_at >= ?2 AND a.captured_at < ?3 \
         AND IFNULL({CURRENT_IN_SESSION}, 'undecided') = 'undecided' AND {NOT_PROTECTED} \
         AND NOT {DECIDED_ELSEWHERE} AND NOT {IN_PENDING_BATCH} ORDER BY {order}",
        filter = filter.clause(),
        list = queue.clause(),
        order = queue.order(),
    )
}

fn queue_all(
    connection: &Connection,
    session_id: &str,
    queue: &QueueKind,
    filter: MediaFilter,
) -> Result<Vec<QueueItem>, StorageError> {
    let (start, end) = queue.range();
    let source = queue_source(queue, filter);
    let mut statement = connection.prepare(&format!("SELECT {ITEM_COLUMNS} {source} LIMIT ?4;"))?;
    let items = statement
        .query_map(
            params![
                session_id,
                start,
                end,
                i64::try_from(MAX_ALBUM_ITEMS).unwrap_or(i64::MAX)
            ],
            item_from_row,
        )?
        .collect::<Result<Vec<_>, _>>()?;
    Ok(items)
}

pub(crate) fn months(
    connection: &Connection,
    command: &ListMonths,
) -> Result<Result<Vec<MonthCount>, ReviewRefusal>, StorageError> {
    if command.offset_minutes.abs() > MAX_OFFSET_MINUTES {
        return Ok(Err(ReviewRefusal::InvalidQueue));
    }
    let local = format!("a.captured_at / 1000 + {} * 60", i64::from(command.offset_minutes));
    let mut statement = connection.prepare(&format!(
        "SELECT CAST(strftime('%Y', {local}, 'unixepoch') AS INTEGER) AS y, \
         CAST(strftime('%m', {local}, 'unixepoch') AS INTEGER) AS m, COUNT(*) FROM clean_assets a \
         WHERE a.available = 1 AND a.frame_of IS NULL {filter} AND {NOT_PROTECTED} AND NOT {DECIDED_ELSEWHERE} AND NOT {IN_PENDING_BATCH} \
         GROUP BY y, m ORDER BY y DESC, m DESC;",
        filter = command.filter.clause(),
    ))?;
    let rows = statement
        .query_map(params![""], |row| {
            Ok(MonthCount {
                year: row.get(0)?,
                month: row.get(1)?,
                left: count(row.get(2)?),
            })
        })?
        .collect::<Result<Vec<_>, _>>()?;
    Ok(Ok(rows))
}

fn queue_next(
    connection: &Connection,
    session_id: &str,
    queue: &QueueKind,
    filter: MediaFilter,
) -> Result<(Vec<QueueItem>, u32), StorageError> {
    let (start, end) = queue.range();
    let source = queue_source(queue, filter);
    let mut statement = connection.prepare(&format!("SELECT {ITEM_COLUMNS} {source} LIMIT ?4;"))?;
    let next = statement
        .query_map(params![session_id, start, end, NEXT_ITEMS], item_from_row)?
        .collect::<Result<Vec<_>, _>>()?;
    let remaining: i64 = connection.query_row(
        &format!("SELECT COUNT(*) FROM (SELECT a.id {source});"),
        params![session_id, start, end],
        |row| row.get(0),
    )?;
    Ok((next, count(remaining)))
}

const BURST_REMOVED: &str = "(a.frame_of IS NOT NULL AND IFNULL((SELECT d.value FROM clean_decisions d \
     WHERE d.session_id = ?1 AND d.asset_id = a.frame_of AND d.superseded = 0 ORDER BY d.sequence DESC LIMIT 1), \
     '') = 'remove')";

fn tray_source(available: bool) -> String {
    tray_source_where(available, false)
}

fn tray_source_where(available: bool, covered: bool) -> String {
    format!(
        "FROM clean_assets a WHERE a.id IN (SELECT asset_id FROM clean_decisions WHERE session_id = ?1) \
         AND a.available = {available} AND {CURRENT_IN_SESSION} = 'remove' AND {covered}{BURST_REMOVED} \
         AND NOT EXISTS (SELECT 1 FROM clean_batch_items bi JOIN clean_batches b ON b.id = bi.batch_id \
         WHERE b.session_id = ?1 AND bi.asset_id = a.id AND bi.result = 'removed')",
        available = i64::from(available),
        covered = if covered { "" } else { "NOT " },
    )
}

pub(crate) fn tray_items(connection: &Connection, session_id: &str) -> Result<Vec<QueueItem>, StorageError> {
    let mut statement = connection.prepare(&format!(
        "SELECT {ITEM_COLUMNS} {} ORDER BY (SELECT MAX(d.sequence) FROM clean_decisions d WHERE d.session_id = ?1 \
         AND d.asset_id = a.id AND d.superseded = 0), a.id;",
        tray_source(true)
    ))?;
    let items = statement
        .query_map(params![session_id], item_from_row)?
        .collect::<Result<Vec<_>, _>>()?;
    Ok(items)
}

fn tray_summary(connection: &Connection, session_id: &str) -> Result<TraySummary, StorageError> {
    let (count_all, known_bytes, unknown) = connection.query_row(
        &format!(
            "SELECT COUNT(*), IFNULL(SUM(a.byte_size), 0), COUNT(*) - COUNT(a.byte_size) {};",
            tray_source(true)
        ),
        params![session_id],
        |row| Ok((row.get::<_, i64>(0)?, row.get::<_, i64>(1)?, row.get::<_, i64>(2)?)),
    )?;
    let unavailable: i64 = connection.query_row(
        &format!("SELECT COUNT(*) {};", tray_source(false)),
        params![session_id],
        |row| row.get(0),
    )?;
    let covered: i64 = connection.query_row(
        &format!("SELECT COUNT(*) {};", tray_source_where(true, true)),
        params![session_id],
        |row| row.get(0),
    )?;
    Ok(TraySummary {
        count: count(count_all),
        known_bytes,
        unknown_size_count: count(unknown),
        unavailable_count: count(unavailable),
        covered_frames: count(covered),
    })
}

struct SessionRow {
    queue: QueueKind,
    filter: MediaFilter,
    open: bool,
}

fn load_session(connection: &Connection, session_id: &str) -> Result<Option<SessionRow>, StorageError> {
    Ok(connection
        .query_row(
            "SELECT queue_kind, queue_arg, media_filter, state FROM clean_sessions WHERE id = ?1;",
            params![session_id],
            |row| {
                let kind: String = row.get(0)?;
                let arg: String = row.get(1)?;
                let filter: String = row.get(2)?;
                let state: String = row.get(3)?;
                Ok(SessionRow {
                    queue: QueueKind::from_sql(&kind, &arg).ok_or_else(|| conversion(0))?,
                    filter: MediaFilter::from_sql(&filter).ok_or_else(|| conversion(2))?,
                    open: state == "open",
                })
            },
        )
        .optional()?)
}

pub(crate) fn open_session(
    connection: &Connection,
    session_id: &str,
) -> Result<Result<(QueueKind, MediaFilter), ReviewRefusal>, StorageError> {
    Ok(match load_session(connection, session_id)? {
        None => Err(ReviewRefusal::SessionNotFound),
        Some(session) if !session.open => Err(ReviewRefusal::SessionClosed),
        Some(session) => Ok((session.queue, session.filter)),
    })
}

pub(crate) fn undo_cutoff(connection: &Connection, session_id: &str) -> Result<i64, StorageError> {
    Ok(connection.query_row(
        "SELECT IFNULL(MAX(b.sequence_cutoff), 0) FROM clean_batches b WHERE b.session_id = ?1 AND b.state = 'settled' \
         AND EXISTS (SELECT 1 FROM clean_batch_items bi WHERE bi.batch_id = b.id AND bi.result = 'removed');",
        params![session_id],
        |row| row.get(0),
    )?)
}

type Latest = (i64, String, Option<String>);

fn latest_decision(connection: &Connection, session_id: &str) -> Result<Option<Latest>, StorageError> {
    Ok(connection
        .query_row(
            "SELECT sequence, asset_id, action_id FROM clean_decisions WHERE session_id = ?1 AND superseded = 0 \
             ORDER BY sequence DESC LIMIT 1;",
            params![session_id],
            |row| Ok((row.get(0)?, row.get(1)?, row.get(2)?)),
        )
        .optional()?)
}

pub(crate) fn pending_batch(connection: &Connection, session_id: &str) -> Result<Option<String>, StorageError> {
    Ok(connection
        .query_row(
            "SELECT id FROM clean_batches WHERE session_id = ?1 AND state = 'pending';",
            params![session_id],
            |row| row.get(0),
        )
        .optional()?)
}

fn position(connection: &Connection, session_id: &str) -> Result<i64, StorageError> {
    Ok(connection.query_row(
        &format!(
            "SELECT COUNT(*) FROM clean_assets a WHERE a.id IN (SELECT asset_id FROM clean_decisions WHERE session_id = ?1) \
             AND IFNULL({CURRENT_IN_SESSION}, 'undecided') <> 'undecided';"
        ),
        params![session_id],
        |row| row.get(0),
    )?)
}

fn touch(connection: &Connection, session_id: &str) -> Result<i64, StorageError> {
    let position = position(connection, session_id)?;
    connection.execute(
        "UPDATE clean_sessions SET position = ?2, last_active_at = ?3 WHERE id = ?1;",
        params![session_id, position, now()],
    )?;
    Ok(position)
}

fn snapshot(
    connection: &Connection,
    session_id: &str,
    queue: QueueKind,
    filter: MediaFilter,
) -> Result<SessionSnapshot, StorageError> {
    let position = touch(connection, session_id)?;
    let (next, remaining) = queue_next(connection, session_id, &queue, filter)?;
    let cutoff = undo_cutoff(connection, session_id)?;
    let can_undo = latest_decision(connection, session_id)?.is_some_and(|(sequence, _, _)| sequence > cutoff);
    Ok(SessionSnapshot {
        session_id: session_id.to_owned(),
        queue,
        filter,
        position: count(position),
        next,
        remaining,
        tray: tray_summary(connection, session_id)?,
        can_undo,
        pending_batch: pending_batch(connection, session_id)?,
    })
}

fn replace_album(connection: &Connection, session_id: &str, members: &[String]) -> Result<(), StorageError> {
    connection.execute(
        "DELETE FROM clean_album_members WHERE session_id = ?1;",
        params![session_id],
    )?;
    let mut insert = connection.prepare(
        "INSERT OR IGNORE INTO clean_album_members (session_id, asset_id, ordinal) \
         SELECT ?1, id, ?3 FROM clean_assets WHERE platform_id = ?2;",
    )?;
    for (ordinal, platform_id) in members.iter().enumerate() {
        insert.execute(params![
            session_id,
            platform_id,
            i64::try_from(ordinal).unwrap_or(i64::MAX)
        ])?;
    }
    Ok(())
}

fn album_members_valid(queue: &QueueKind, members: &[String]) -> bool {
    match queue {
        QueueKind::Album { .. } => {
            members.len() <= MAX_ALBUM_ITEMS
                && members
                    .iter()
                    .all(|id| !id.is_empty() && id.len() <= MAX_ALBUM_ID_BYTES)
        }
        _ => members.is_empty(),
    }
}

fn start(
    connection: &Connection,
    command: &StartSession,
) -> Result<Result<SessionSnapshot, ReviewRefusal>, StorageError> {
    if !command.queue.valid() {
        return Ok(Err(ReviewRefusal::InvalidQueue));
    }
    if !album_members_valid(&command.queue, &command.album_members) {
        return Ok(Err(ReviewRefusal::InvalidAlbum));
    }
    let album = matches!(command.queue, QueueKind::Album { .. });
    let (kind, arg) = command.queue.to_sql();
    let existing: Option<String> = connection
        .query_row(
            "SELECT id FROM clean_sessions WHERE queue_kind = ?1 AND queue_arg = ?2 AND media_filter = ?3 \
             AND state = 'open';",
            params![kind, arg, command.filter.as_sql()],
            |row| row.get(0),
        )
        .optional()?;
    if let Some(session_id) = existing {
        if album {
            replace_album(connection, &session_id, &command.album_members)?;
        }
        return Ok(Ok(snapshot(
            connection,
            &session_id,
            command.queue.clone(),
            command.filter,
        )?));
    }
    let session_id = Uuid::now_v7().to_string();
    let created = now();
    if album {
        connection.execute(
            "INSERT INTO clean_sessions (id, queue_kind, queue_arg, media_filter, created_at, last_active_at, position, \
             state) VALUES (?1, ?2, ?3, ?4, ?5, ?5, 0, 'open');",
            params![session_id, kind, arg, command.filter.as_sql(), created],
        )?;
        replace_album(connection, &session_id, &command.album_members)?;
    }
    let (_, remaining) = queue_next(connection, &session_id, &command.queue, command.filter)?;
    if remaining == 0 {
        if album {
            connection.execute(
                "DELETE FROM clean_album_members WHERE session_id = ?1;",
                params![session_id],
            )?;
            connection.execute("DELETE FROM clean_sessions WHERE id = ?1;", params![session_id])?;
        }
        return Ok(Err(ReviewRefusal::EmptyQueue));
    }
    if !album {
        connection.execute(
            "INSERT INTO clean_sessions (id, queue_kind, queue_arg, media_filter, created_at, last_active_at, position, \
             state) VALUES (?1, ?2, ?3, ?4, ?5, ?5, 0, 'open');",
            params![session_id, kind, arg, command.filter.as_sql(), created],
        )?;
    }
    Ok(Ok(snapshot(
        connection,
        &session_id,
        command.queue.clone(),
        command.filter,
    )?))
}

fn resume(
    connection: &Connection,
    command: &ResumeSession,
) -> Result<Result<SessionSnapshot, ReviewRefusal>, StorageError> {
    let session_id = command.session_id.as_str();
    let (queue, filter) = match open_session(connection, session_id)? {
        Ok(session) => session,
        Err(refusal) => return Ok(Err(refusal)),
    };
    if matches!(queue, QueueKind::Album { .. }) {
        match &command.album {
            AlbumUpdate::Unchanged => {}
            AlbumUpdate::Gone => {
                if pending_batch(connection, session_id)?.is_none() {
                    connection.execute(
                        "UPDATE clean_sessions SET state = 'closed', last_active_at = ?2 WHERE id = ?1;",
                        params![session_id, now()],
                    )?;
                }
                return Ok(Err(ReviewRefusal::AlbumNotFound));
            }
            AlbumUpdate::Members(members) => {
                if !album_members_valid(&queue, members) {
                    return Ok(Err(ReviewRefusal::InvalidAlbum));
                }
                replace_album(connection, session_id, members)?;
            }
        }
    }
    Ok(Ok(snapshot(connection, session_id, queue, filter)?))
}

fn close(connection: &Connection, session_id: &str) -> Result<Result<(), ReviewRefusal>, StorageError> {
    if let Err(refusal) = open_session(connection, session_id)? {
        return Ok(Err(refusal));
    }
    if pending_batch(connection, session_id)?.is_some() {
        return Ok(Err(ReviewRefusal::BatchPending));
    }
    connection.execute(
        "UPDATE clean_sessions SET state = 'closed', last_active_at = ?2 WHERE id = ?1;",
        params![session_id, now()],
    )?;
    Ok(Ok(()))
}

pub(crate) fn asset_locked(connection: &Connection, asset_id: &str) -> Result<bool, StorageError> {
    Ok(connection.query_row(
        "SELECT EXISTS (SELECT 1 FROM clean_batch_items bi JOIN clean_batches b ON b.id = bi.batch_id \
         WHERE b.state = 'pending' AND bi.asset_id = ?1);",
        params![asset_id],
        |row| row.get(0),
    )?)
}

fn record(
    connection: &Connection,
    command: &RecordDecision,
) -> Result<Result<SessionSnapshot, ReviewRefusal>, StorageError> {
    let (queue, filter) = match open_session(connection, &command.session_id)? {
        Ok(session) => session,
        Err(refusal) => return Ok(Err(refusal)),
    };
    let available: Option<bool> = connection
        .query_row(
            "SELECT available FROM clean_assets WHERE id = ?1;",
            params![command.asset_id],
            |row| row.get(0),
        )
        .optional()?;
    match available {
        None => return Ok(Err(ReviewRefusal::UnknownItem)),
        Some(false) => return Ok(Err(ReviewRefusal::ItemUnavailable)),
        Some(true) => {}
    }
    if asset_locked(connection, &command.asset_id)? {
        return Ok(Err(ReviewRefusal::ItemLocked));
    }
    insert_decision(connection, &command.session_id, &command.asset_id, command.value, None)?;
    Ok(Ok(snapshot(connection, &command.session_id, queue, filter)?))
}

fn record_many(
    connection: &Connection,
    command: &RecordDecisions,
) -> Result<Result<BulkOutcome, ReviewRefusal>, StorageError> {
    let (queue, filter) = match open_session(connection, &command.session_id)? {
        Ok(session) => session,
        Err(refusal) => return Ok(Err(refusal)),
    };
    let mut seen = std::collections::HashSet::new();
    let ids: Vec<&String> = command.asset_ids.iter().filter(|id| seen.insert(id.as_str())).collect();
    if ids.len() > MAX_BULK_ITEMS {
        return Ok(Err(ReviewRefusal::TooManyItems));
    }
    let mut unknown = 0_u32;
    let mut locked = 0_u32;
    let mut available = Vec::with_capacity(ids.len());
    for id in ids {
        let state: Option<bool> = connection
            .query_row(
                "SELECT available FROM clean_assets WHERE id = ?1;",
                params![id],
                |row| row.get(0),
            )
            .optional()?;
        match state {
            None => unknown += 1,
            Some(false) => {}
            Some(true) if asset_locked(connection, id)? => locked += 1,
            Some(true) => available.push(id),
        }
    }
    if unknown > 0 {
        return Ok(Err(ReviewRefusal::UnknownItems(unknown)));
    }
    if locked > 0 {
        return Ok(Err(ReviewRefusal::ItemsLocked(locked)));
    }
    let dropped = count((command.asset_ids.len() - available.len()) as i64);
    let action_id = Uuid::now_v7().to_string();
    for id in &available {
        insert_decision(connection, &command.session_id, id, command.value, Some(&action_id))?;
    }
    Ok(Ok(BulkOutcome {
        action_id,
        dropped_unavailable: dropped,
        snapshot: snapshot(connection, &command.session_id, queue, filter)?,
    }))
}

pub(crate) fn insert_decision(
    connection: &Connection,
    session_id: &str,
    asset_id: &str,
    value: DecisionValue,
    action_id: Option<&str>,
) -> Result<(), StorageError> {
    connection.execute(
        "INSERT INTO clean_decisions (session_id, sequence, asset_id, value, recorded_at, superseded, action_id) \
         VALUES (?1, (SELECT IFNULL(MAX(sequence), 0) + 1 FROM clean_decisions WHERE session_id = ?1), ?2, ?3, ?4, 0, \
         ?5);",
        params![session_id, asset_id, value.as_sql(), now(), action_id],
    )?;
    Ok(())
}

pub(crate) fn list_session(connection: &Connection, queue: &QueueKind) -> Result<String, StorageError> {
    let (kind, arg) = queue.to_sql();
    let filter = MediaFilter::All.as_sql();
    let existing: Option<String> = connection
        .query_row(
            "SELECT id FROM clean_sessions WHERE queue_kind = ?1 AND queue_arg = ?2 AND media_filter = ?3 \
             AND state = 'open';",
            params![kind, arg, filter],
            |row| row.get(0),
        )
        .optional()?;
    if let Some(session_id) = existing {
        return Ok(session_id);
    }
    let session_id = Uuid::now_v7().to_string();
    connection.execute(
        "INSERT INTO clean_sessions (id, queue_kind, queue_arg, media_filter, created_at, last_active_at, position, state) \
         VALUES (?1, ?2, ?3, ?4, ?5, ?5, 0, 'open');",
        params![session_id, kind, arg, filter, now()],
    )?;
    Ok(session_id)
}

pub(crate) fn current_decision(connection: &Connection, asset_id: &str) -> Result<Option<DecisionValue>, StorageError> {
    let value: Option<String> = connection
        .query_row(
            "SELECT d.value FROM clean_decisions d JOIN clean_sessions s ON s.id = d.session_id \
             WHERE s.state = 'open' AND d.asset_id = ?1 AND d.superseded = 0 \
             AND d.sequence = (SELECT MAX(e.sequence) FROM clean_decisions e WHERE e.session_id = d.session_id \
             AND e.asset_id = d.asset_id AND e.superseded = 0) \
             ORDER BY d.recorded_at DESC, d.session_id DESC LIMIT 1;",
            params![asset_id],
            |row| row.get(0),
        )
        .optional()?;
    Ok(value.as_deref().and_then(DecisionValue::from_sql))
}

fn undo(connection: &Connection, session_id: &str) -> Result<Result<UndoOutcome, ReviewRefusal>, StorageError> {
    let (queue, filter) = match open_session(connection, session_id)? {
        Ok(session) => session,
        Err(refusal) => return Ok(Err(refusal)),
    };
    let cutoff = undo_cutoff(connection, session_id)?;
    let Some((sequence, asset_id, action_id)) =
        latest_decision(connection, session_id)?.filter(|(sequence, _, _)| *sequence > cutoff)
    else {
        return Ok(Err(ReviewRefusal::NothingToUndo));
    };
    let steps: Vec<(i64, String)> = match &action_id {
        None => vec![(sequence, asset_id.clone())],
        Some(action) => {
            let mut statement = connection.prepare(
                "SELECT sequence, asset_id FROM clean_decisions WHERE session_id = ?1 AND action_id = ?2 \
                 AND superseded = 0 AND sequence > ?3;",
            )?;
            statement
                .query_map(params![session_id, action, cutoff], |row| {
                    Ok((row.get(0)?, row.get(1)?))
                })?
                .collect::<Result<Vec<_>, _>>()?
        }
    };
    for (_, asset) in &steps {
        if asset_locked(connection, asset)? {
            return Ok(Err(ReviewRefusal::ItemLocked));
        }
    }
    for (step, _) in &steps {
        connection.execute(
            "UPDATE clean_decisions SET superseded = 1 WHERE session_id = ?1 AND sequence = ?2;",
            params![session_id, step],
        )?;
    }
    let restored: Option<String> = connection
        .query_row(
            "SELECT value FROM clean_decisions WHERE session_id = ?1 AND asset_id = ?2 AND superseded = 0 \
             ORDER BY sequence DESC LIMIT 1;",
            params![session_id, asset_id],
            |row| row.get(0),
        )
        .optional()?;
    let restored = match restored {
        None => DecisionValue::Undecided,
        Some(value) => DecisionValue::from_sql(&value).ok_or_else(|| StorageError::from(conversion(0)))?,
    };
    let item = connection.query_row(
        &format!("SELECT {ITEM_COLUMNS} FROM clean_assets a WHERE a.id = ?1;"),
        params![asset_id],
        item_from_row,
    )?;
    Ok(Ok(UndoOutcome {
        item,
        restored,
        reversed: count(steps.len() as i64),
        snapshot: snapshot(connection, session_id, queue, filter)?,
    }))
}
