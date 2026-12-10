use crate::commands::{
    AccessLevel, AssetMetadata, CompoundKind, LibraryRefusal, LibraryStatus, MediaKind, SyncCounts, SyncLibraryPage,
};

use super::engine::CleanFailure;

#[derive(Debug, Clone, Copy)]
pub enum CleanMediaKind {
    Photo,
    Video,
}

#[derive(Debug, Clone, Copy)]
pub enum CleanCompoundKind {
    Single,
    LivePair,
    Burst,
    RawPair,
    MotionPhoto,
}

#[derive(Debug, Clone, Copy)]
pub enum CleanAccessLevel {
    None,
    Denied,
    Restricted,
    Partial,
    Full,
}

#[derive(Debug, Clone)]
pub struct CleanAssetMetadata {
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
    pub burst_key: Option<String>,
    pub favourite: bool,
}

#[derive(Debug, Clone)]
pub struct CleanSyncPage {
    pub generation: i64,
    pub access: CleanAccessLevel,
    pub items: Vec<CleanAssetMetadata>,
    pub last: bool,
}

#[derive(Debug, Clone)]
pub struct CleanSyncCounts {
    pub added: u32,
    pub changed: u32,
    pub unavailable: u32,
}

#[derive(Debug, Clone)]
pub struct CleanLibraryStatus {
    pub generation: i64,
    pub sync_complete: bool,
    pub available_photos: u32,
    pub available_videos: u32,
}

impl From<CleanSyncPage> for SyncLibraryPage {
    fn from(page: CleanSyncPage) -> Self {
        Self {
            generation: page.generation,
            access: match page.access {
                CleanAccessLevel::None => AccessLevel::None,
                CleanAccessLevel::Denied => AccessLevel::Denied,
                CleanAccessLevel::Restricted => AccessLevel::Restricted,
                CleanAccessLevel::Partial => AccessLevel::Partial,
                CleanAccessLevel::Full => AccessLevel::Full,
            },
            items: page.items.into_iter().map(AssetMetadata::from).collect(),
            last: page.last,
        }
    }
}

impl From<CleanAssetMetadata> for AssetMetadata {
    fn from(item: CleanAssetMetadata) -> Self {
        Self {
            platform_id: item.platform_id,
            media_kind: match item.media_kind {
                CleanMediaKind::Photo => MediaKind::Photo,
                CleanMediaKind::Video => MediaKind::Video,
            },
            compound_kind: match item.compound_kind {
                CleanCompoundKind::Single => CompoundKind::Single,
                CleanCompoundKind::LivePair => CompoundKind::LivePair,
                CleanCompoundKind::Burst => CompoundKind::Burst,
                CleanCompoundKind::RawPair => CompoundKind::RawPair,
                CleanCompoundKind::MotionPhoto => CompoundKind::MotionPhoto,
            },
            part_count: item.part_count,
            captured_at_ms: item.captured_at_ms,
            pixel_width: item.pixel_width,
            pixel_height: item.pixel_height,
            duration_seconds: item.duration_seconds,
            byte_size: item.byte_size,
            on_device: item.on_device,
            screen_capture: item.screen_capture,
            burst_key: item.burst_key,
            favourite: item.favourite,
        }
    }
}

impl From<SyncCounts> for CleanSyncCounts {
    fn from(counts: SyncCounts) -> Self {
        Self {
            added: counts.added,
            changed: counts.changed,
            unavailable: counts.unavailable,
        }
    }
}

impl From<LibraryStatus> for CleanLibraryStatus {
    fn from(status: LibraryStatus) -> Self {
        Self {
            generation: status.generation,
            sync_complete: status.sync_complete,
            available_photos: status.available_photos,
            available_videos: status.available_videos,
        }
    }
}

impl From<LibraryRefusal> for CleanFailure {
    fn from(refusal: LibraryRefusal) -> Self {
        let (code, message) = match refusal {
            LibraryRefusal::InvalidPage(reason) => ("clean.library.invalid_page", reason),
            LibraryRefusal::StaleGeneration => (
                "clean.library.stale_generation",
                "this page belongs to an older sync".to_owned(),
            ),
        };
        Self {
            code: code.to_owned(),
            message,
            count: None,
        }
    }
}
