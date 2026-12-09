mod batch;
mod library;
mod review;
mod stats;

use std::time::{SystemTime, UNIX_EPOCH};

use brick_engine::{CommandBus, CommandError, SharedStore};

pub use batch::{
    BatchOutcome, BatchResult, ListPendingBatches, PendingBatch, PrepareBatch, PreparedBatch, SettleBatch,
};
pub use library::{
    AccessLevel, AssetMetadata, CompoundKind, LibraryRefusal, LibraryStatus, MAX_PAGE_ITEMS, MediaKind,
    ReadLibraryStatus, SyncCounts, SyncLibraryPage,
};
pub use review::{
    CloseSession, DecisionValue, ListTray, MediaFilter, QueueItem, QueueKind, RecordDecision, ResumeSession,
    ReviewRefusal, SessionSnapshot, StartSession, TraySummary, UndoDecision, UndoOutcome,
};
pub use stats::{ReadStats, SessionStats, Stats};

pub fn register(bus: &mut CommandBus, store: &SharedStore) -> Result<(), CommandError> {
    library::register(bus, store)?;
    review::register(bus, store)?;
    batch::register(bus, store)?;
    stats::register(bus, store)
}

fn now() -> i64 {
    SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .map_or(0, |d| i64::try_from(d.as_secs()).unwrap_or(i64::MAX))
}

fn count(value: i64) -> u32 {
    u32::try_from(value.max(0)).unwrap_or(u32::MAX)
}
