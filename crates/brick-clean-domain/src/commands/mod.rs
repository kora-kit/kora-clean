mod batch;
mod burst;
mod conversion;
mod groups;
mod insights;
mod library;
mod protect;
mod review;
mod scan;
mod series;
mod similarity;
mod stats;

use std::time::{SystemTime, UNIX_EPOCH};

use brick_engine::{CommandBus, CommandError, SharedStore};

pub use batch::{
    BatchOutcome, BatchResult, ListPendingBatches, PendingBatch, PrepareBatch, PreparedBatch, SettleBatch,
};
pub use burst::{
    BurstFrame, BurstFrameInput, BurstPicker, BurstRefusal, BurstResolution, ListTrayFrames, MarkFramesGone, OpenBurst,
    ResolveBurst,
};
pub use conversion::{
    ConversionKind, ConversionPlan, ConversionRecorded, ConversionRefusal, ConversionReport, NewItemProtection,
    NotConvertible, PlanConversion, ProtectNewItem, RecordConversion,
};
pub use groups::{
    DismissGroup, Group, GroupList, GroupListKind, GroupMember, GroupRefusal, GroupResolution, ListGroups, ResolveGroup,
};
pub use insights::{ExportData, ExportRefusal, ExportedData, ReadWidgetSnapshot, WidgetSnapshot};
pub use library::{
    AccessLevel, AssetMetadata, CompoundKind, LibraryRefusal, LibraryStatus, MAX_PAGE_ITEMS, MediaKind,
    ReadLibraryStatus, SyncCounts, SyncLibraryPage,
};
pub use protect::{ProtectOutcome, ProtectRefusal, SetProtected};
pub use review::{
    AlbumUpdate, BulkOutcome, CloseSession, DecisionValue, ListMonths, ListQueue, ListTray, MediaFilter, MonthCount,
    QueueItem, QueueKind, RecordDecision, RecordDecisions, ResumeSession, ReviewRefusal, SessionSnapshot, StartSession,
    TraySummary, UndoDecision, UndoOutcome,
};
pub use scan::{
    CancelScan, NextScanWork, PartChunk, ScanBatch, ScanInput, ScanKind, ScanProgress, ScanRefusal, ScanStarted,
    ScanWork, StartScan, SubmitScanInput,
};
pub use similarity::{PixelLayout, Preview};
pub use stats::{LocalClock, ReadStats, SessionStats, Stats};

pub fn register(bus: &mut CommandBus, store: &SharedStore) -> Result<(), CommandError> {
    library::register(bus, store)?;
    review::register(bus, store)?;
    batch::register(bus, store)?;
    scan::register(bus, store)?;
    groups::register(bus, store)?;
    protect::register(bus, store)?;
    insights::register(bus, store)?;
    conversion::register(bus, store)?;
    burst::register(bus, store)?;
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
