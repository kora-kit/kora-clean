use crate::commands::{
    AlbumUpdate, BatchOutcome, BatchResult, BulkOutcome, CompoundKind, DecisionValue, MediaFilter, MediaKind,
    MonthCount, PendingBatch, PreparedBatch, ProtectOutcome, ProtectRefusal, QueueItem, QueueKind, ReviewRefusal,
    SessionSnapshot, SessionStats, Stats, TraySummary, UndoOutcome,
};

use super::engine::CleanFailure;
use super::library::{CleanCompoundKind, CleanMediaKind};

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum CleanQueue {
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

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum CleanAlbumUpdate {
    Unchanged,
    Members(Vec<String>),
    Gone,
}

impl From<CleanAlbumUpdate> for AlbumUpdate {
    fn from(update: CleanAlbumUpdate) -> Self {
        match update {
            CleanAlbumUpdate::Unchanged => Self::Unchanged,
            CleanAlbumUpdate::Members(members) => Self::Members(members),
            CleanAlbumUpdate::Gone => Self::Gone,
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum CleanMediaFilter {
    All,
    Photos,
    Videos,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum CleanDecision {
    Keep,
    Remove,
    Skip,
    Undecided,
}

#[derive(Debug, Clone)]
pub struct CleanQueueItem {
    pub asset_id: String,
    pub platform_id: String,
    pub media_kind: CleanMediaKind,
    pub compound_kind: CleanCompoundKind,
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

#[derive(Debug, Clone)]
pub struct CleanBulkOutcome {
    pub action_id: String,
    pub dropped_unavailable: u32,
    pub snapshot: CleanSessionSnapshot,
}

#[derive(Debug, Clone, Copy)]
pub struct CleanMonthCount {
    pub year: i32,
    pub month: u32,
    pub left: u32,
}

#[derive(Debug, Clone, Copy)]
pub struct CleanProtectOutcome {
    pub changed: u32,
    pub left_tray: u32,
}

#[derive(Debug, Clone)]
pub struct CleanTraySummary {
    pub count: u32,
    pub known_bytes: i64,
    pub unknown_size_count: u32,
    pub unavailable_count: u32,
    pub covered_frames: u32,
}

#[derive(Debug, Clone)]
pub struct CleanSessionSnapshot {
    pub session_id: String,
    pub queue: CleanQueue,
    pub filter: CleanMediaFilter,
    pub position: u32,
    pub next: Vec<CleanQueueItem>,
    pub remaining: u32,
    pub tray: CleanTraySummary,
    pub can_undo: bool,
    pub pending_batch: Option<String>,
}

#[derive(Debug, Clone)]
pub struct CleanUndoOutcome {
    pub item: CleanQueueItem,
    pub restored: CleanDecision,
    pub reversed: u32,
    pub snapshot: CleanSessionSnapshot,
}

#[derive(Debug, Clone)]
pub struct CleanPreparedBatch {
    pub batch_id: String,
    pub platform_ids: Vec<String>,
    pub count: u32,
    pub known_bytes: i64,
    pub unknown_size_count: u32,
    pub requests: u32,
    pub left_count: u32,
    pub left_known_bytes: i64,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum CleanBatchOutcome {
    AllRemoved,
    SomeRemoved,
    Cancelled,
    Failed,
}

#[derive(Debug, Clone)]
pub struct CleanBatchResult {
    pub outcome: CleanBatchOutcome,
    pub removed: u32,
    pub still_present: u32,
    pub dropped_unavailable: u32,
    pub freed_bytes: i64,
    pub removed_unknown_size: u32,
}

#[derive(Debug, Clone)]
pub struct CleanPendingBatch {
    pub batch_id: String,
    pub session_id: String,
    pub platform_ids: Vec<String>,
}

#[derive(Debug, Clone)]
pub struct CleanSessionStats {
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

#[derive(Debug, Clone)]
pub struct CleanStats {
    pub reviewed: u32,
    pub kept: u32,
    pub skipped: u32,
    pub removed: u32,
    pub freed_bytes: i64,
    pub converted_bytes: i64,
    pub removed_unknown_size: u32,
    pub current_streak: u32,
    pub longest_streak: u32,
    pub sessions: Vec<CleanSessionStats>,
}

impl From<CleanQueue> for QueueKind {
    fn from(queue: CleanQueue) -> Self {
        match queue {
            CleanQueue::Newest => Self::Newest,
            CleanQueue::Oldest => Self::Oldest,
            CleanQueue::Largest => Self::Largest,
            CleanQueue::Month { start_ms, end_ms } => Self::Month { start_ms, end_ms },
            CleanQueue::ScreenCaptures => Self::ScreenCaptures,
            CleanQueue::LargeVideos => Self::LargeVideos,
            CleanQueue::Identical => Self::Identical,
            CleanQueue::ThisDay {
                month,
                day,
                year,
                offset_minutes,
            } => Self::ThisDay {
                month,
                day,
                year,
                offset_minutes,
            },
            CleanQueue::Album { album_id } => Self::Album { album_id },
            CleanQueue::SetAside => Self::SetAside,
            CleanQueue::LookAlike => Self::LookAlike,
            CleanQueue::ScreenLookAlike => Self::ScreenLookAlike,
            CleanQueue::VideoLookAlike => Self::VideoLookAlike,
            CleanQueue::SoftShots => Self::SoftShots,
        }
    }
}

impl From<QueueKind> for CleanQueue {
    fn from(queue: QueueKind) -> Self {
        match queue {
            QueueKind::Newest => Self::Newest,
            QueueKind::Oldest => Self::Oldest,
            QueueKind::Largest => Self::Largest,
            QueueKind::Month { start_ms, end_ms } => Self::Month { start_ms, end_ms },
            QueueKind::ScreenCaptures => Self::ScreenCaptures,
            QueueKind::LargeVideos => Self::LargeVideos,
            QueueKind::Identical => Self::Identical,
            QueueKind::ThisDay {
                month,
                day,
                year,
                offset_minutes,
            } => Self::ThisDay {
                month,
                day,
                year,
                offset_minutes,
            },
            QueueKind::Album { album_id } => Self::Album { album_id },
            QueueKind::SetAside => Self::SetAside,
            QueueKind::LookAlike => Self::LookAlike,
            QueueKind::ScreenLookAlike => Self::ScreenLookAlike,
            QueueKind::VideoLookAlike => Self::VideoLookAlike,
            QueueKind::SoftShots => Self::SoftShots,
        }
    }
}

impl From<CleanMediaFilter> for MediaFilter {
    fn from(filter: CleanMediaFilter) -> Self {
        match filter {
            CleanMediaFilter::All => Self::All,
            CleanMediaFilter::Photos => Self::Photos,
            CleanMediaFilter::Videos => Self::Videos,
        }
    }
}

impl From<MediaFilter> for CleanMediaFilter {
    fn from(filter: MediaFilter) -> Self {
        match filter {
            MediaFilter::All => Self::All,
            MediaFilter::Photos => Self::Photos,
            MediaFilter::Videos => Self::Videos,
        }
    }
}

impl From<CleanDecision> for DecisionValue {
    fn from(decision: CleanDecision) -> Self {
        match decision {
            CleanDecision::Keep => Self::Keep,
            CleanDecision::Remove => Self::Remove,
            CleanDecision::Skip => Self::Skip,
            CleanDecision::Undecided => Self::Undecided,
        }
    }
}

impl From<DecisionValue> for CleanDecision {
    fn from(decision: DecisionValue) -> Self {
        match decision {
            DecisionValue::Keep => Self::Keep,
            DecisionValue::Remove => Self::Remove,
            DecisionValue::Skip => Self::Skip,
            DecisionValue::Undecided => Self::Undecided,
        }
    }
}

impl From<QueueItem> for CleanQueueItem {
    fn from(item: QueueItem) -> Self {
        Self {
            asset_id: item.asset_id,
            platform_id: item.platform_id,
            media_kind: match item.media_kind {
                MediaKind::Photo => CleanMediaKind::Photo,
                MediaKind::Video => CleanMediaKind::Video,
            },
            compound_kind: match item.compound_kind {
                CompoundKind::Single => CleanCompoundKind::Single,
                CompoundKind::LivePair => CleanCompoundKind::LivePair,
                CompoundKind::Burst => CleanCompoundKind::Burst,
                CompoundKind::RawPair => CleanCompoundKind::RawPair,
                CompoundKind::MotionPhoto => CleanCompoundKind::MotionPhoto,
            },
            part_count: item.part_count,
            captured_at_ms: item.captured_at_ms,
            pixel_width: item.pixel_width,
            pixel_height: item.pixel_height,
            duration_seconds: item.duration_seconds,
            byte_size: item.byte_size,
            on_device: item.on_device,
            screen_capture: item.screen_capture,
            favourite: item.favourite,
            protected: item.protected,
        }
    }
}

impl From<TraySummary> for CleanTraySummary {
    fn from(tray: TraySummary) -> Self {
        Self {
            count: tray.count,
            known_bytes: tray.known_bytes,
            unknown_size_count: tray.unknown_size_count,
            unavailable_count: tray.unavailable_count,
            covered_frames: tray.covered_frames,
        }
    }
}

impl From<SessionSnapshot> for CleanSessionSnapshot {
    fn from(snapshot: SessionSnapshot) -> Self {
        Self {
            session_id: snapshot.session_id,
            queue: snapshot.queue.into(),
            filter: snapshot.filter.into(),
            position: snapshot.position,
            next: snapshot.next.into_iter().map(CleanQueueItem::from).collect(),
            remaining: snapshot.remaining,
            tray: snapshot.tray.into(),
            can_undo: snapshot.can_undo,
            pending_batch: snapshot.pending_batch,
        }
    }
}

impl From<UndoOutcome> for CleanUndoOutcome {
    fn from(outcome: UndoOutcome) -> Self {
        Self {
            item: outcome.item.into(),
            restored: outcome.restored.into(),
            reversed: outcome.reversed,
            snapshot: outcome.snapshot.into(),
        }
    }
}

impl From<PreparedBatch> for CleanPreparedBatch {
    fn from(batch: PreparedBatch) -> Self {
        Self {
            batch_id: batch.batch_id,
            platform_ids: batch.platform_ids,
            count: batch.count,
            known_bytes: batch.known_bytes,
            unknown_size_count: batch.unknown_size_count,
            requests: batch.requests,
            left_count: batch.left_count,
            left_known_bytes: batch.left_known_bytes,
        }
    }
}

impl From<BatchResult> for CleanBatchResult {
    fn from(result: BatchResult) -> Self {
        Self {
            outcome: match result.outcome {
                BatchOutcome::AllRemoved => CleanBatchOutcome::AllRemoved,
                BatchOutcome::SomeRemoved => CleanBatchOutcome::SomeRemoved,
                BatchOutcome::Cancelled => CleanBatchOutcome::Cancelled,
                BatchOutcome::Failed => CleanBatchOutcome::Failed,
            },
            removed: result.removed,
            still_present: result.still_present,
            dropped_unavailable: result.dropped_unavailable,
            freed_bytes: result.freed_bytes,
            removed_unknown_size: result.removed_unknown_size,
        }
    }
}

impl From<PendingBatch> for CleanPendingBatch {
    fn from(batch: PendingBatch) -> Self {
        Self {
            batch_id: batch.batch_id,
            session_id: batch.session_id,
            platform_ids: batch.platform_ids,
        }
    }
}

impl From<SessionStats> for CleanSessionStats {
    fn from(stats: SessionStats) -> Self {
        Self {
            session_id: stats.session_id,
            open: stats.open,
            reviewed: stats.reviewed,
            kept: stats.kept,
            skipped: stats.skipped,
            removed: stats.removed,
            freed_bytes: stats.freed_bytes,
            converted_bytes: stats.converted_bytes,
            removed_unknown_size: stats.removed_unknown_size,
        }
    }
}

impl From<Stats> for CleanStats {
    fn from(stats: Stats) -> Self {
        Self {
            reviewed: stats.reviewed,
            kept: stats.kept,
            skipped: stats.skipped,
            removed: stats.removed,
            freed_bytes: stats.freed_bytes,
            converted_bytes: stats.converted_bytes,
            removed_unknown_size: stats.removed_unknown_size,
            current_streak: stats.streaks.current,
            longest_streak: stats.streaks.longest,
            sessions: stats.sessions.into_iter().map(CleanSessionStats::from).collect(),
        }
    }
}

impl From<BulkOutcome> for CleanBulkOutcome {
    fn from(outcome: BulkOutcome) -> Self {
        Self {
            action_id: outcome.action_id,
            dropped_unavailable: outcome.dropped_unavailable,
            snapshot: outcome.snapshot.into(),
        }
    }
}

impl From<MonthCount> for CleanMonthCount {
    fn from(month: MonthCount) -> Self {
        Self {
            year: month.year,
            month: month.month,
            left: month.left,
        }
    }
}

impl From<ProtectOutcome> for CleanProtectOutcome {
    fn from(outcome: ProtectOutcome) -> Self {
        Self {
            changed: outcome.changed,
            left_tray: outcome.left_tray,
        }
    }
}

fn counted(code: &str, message: &str, count: u32) -> CleanFailure {
    CleanFailure {
        code: code.to_owned(),
        message: message.to_owned(),
        count: Some(count),
    }
}

impl From<ProtectRefusal> for CleanFailure {
    fn from(refusal: ProtectRefusal) -> Self {
        match refusal {
            ProtectRefusal::UnknownItems(n) => counted("clean.protect.unknown_items", "some items are unknown", n),
            ProtectRefusal::ItemsLocked(n) => {
                counted("clean.decision.items_locked", "some items are in a pending batch", n)
            }
            ProtectRefusal::TooManyItems => counted("clean.decision.too_many_items", "too many items", 0),
        }
    }
}

impl From<ReviewRefusal> for CleanFailure {
    fn from(refusal: ReviewRefusal) -> Self {
        let (code, message) = match refusal {
            ReviewRefusal::UnknownItems(n) => {
                return counted("clean.decision.unknown_items", "some items are unknown", n);
            }
            ReviewRefusal::ItemsLocked(n) => {
                return counted("clean.decision.items_locked", "some items are in a pending batch", n);
            }
            ReviewRefusal::EmptyQueue => ("clean.session.empty_queue", "the queue holds no items"),
            ReviewRefusal::InvalidQueue => ("clean.session.invalid_queue", "the queue range is empty"),
            ReviewRefusal::SessionNotFound => ("clean.session.not_found", "no such session"),
            ReviewRefusal::SessionClosed => ("clean.session.closed", "the session is closed"),
            ReviewRefusal::BatchPending => ("clean.session.batch_pending", "the session has a pending batch"),
            ReviewRefusal::UnknownItem => ("clean.decision.unknown_item", "no such item"),
            ReviewRefusal::ItemUnavailable => ("clean.decision.item_unavailable", "the item is no longer available"),
            ReviewRefusal::ItemLocked => ("clean.decision.item_locked", "the item is in a pending batch"),
            ReviewRefusal::NothingToUndo => ("clean.decision.nothing_to_undo", "there is nothing to undo"),
            ReviewRefusal::EmptyTray => ("clean.batch.empty_tray", "the tray is empty"),
            ReviewRefusal::BatchAlreadyPending => ("clean.batch.already_pending", "a batch is already pending"),
            ReviewRefusal::InvalidRequestLimit => ("clean.batch.invalid_limit", "the request limit is zero"),
            ReviewRefusal::UnknownBatch => ("clean.batch.unknown", "no such batch"),
            ReviewRefusal::AlreadySettled => ("clean.batch.already_settled", "the batch is already settled"),
            ReviewRefusal::InvalidReport => ("clean.batch.invalid_report", "the report lists too many items"),
            ReviewRefusal::AlbumNotFound => ("clean.session.album_not_found", "the album no longer exists"),
            ReviewRefusal::InvalidAlbum => ("clean.session.invalid_album", "the album members are not valid"),
            ReviewRefusal::TooManyItems => (
                "clean.decision.too_many_items",
                "a bulk action holds at most 1000 items",
            ),
            ReviewRefusal::InvalidBatchSize => ("clean.batch.invalid_size", "the batch size is zero"),
        };
        Self {
            code: code.to_owned(),
            message: message.to_owned(),
            count: None,
        }
    }
}
