use crate::commands::{
    Group, GroupList, GroupListKind, GroupMember, GroupRefusal, GroupResolution, PartChunk, PixelLayout, Preview,
    ScanBatch, ScanInput, ScanKind, ScanProgress, ScanRefusal, ScanStarted, ScanWork,
};

use super::engine::CleanFailure;
use super::review::{CleanDecision, CleanQueueItem};

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum CleanScanKind {
    Identical,
    LookAlike,
    ScreenLookAlike,
    VideoLookAlike,
    SoftShots,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum CleanPixelLayout {
    Grey,
    Rgb,
    Rgba,
}

impl From<CleanPixelLayout> for PixelLayout {
    fn from(layout: CleanPixelLayout) -> Self {
        match layout {
            CleanPixelLayout::Grey => Self::Grey,
            CleanPixelLayout::Rgb => Self::Rgb,
            CleanPixelLayout::Rgba => Self::Rgba,
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct CleanScanProgress {
    pub finished: u32,
    pub total: u32,
}

#[derive(Debug, Clone)]
pub struct CleanScanStarted {
    pub scan_id: String,
    pub progress: CleanScanProgress,
}

#[derive(Debug, Clone)]
pub enum CleanScanWork {
    Hash {
        asset_id: String,
        platform_id: String,
        part_count: u32,
    },
    Compare {
        asset_id: String,
        platform_id: String,
        reference_id: String,
        reference_platform_id: String,
        part_count: u32,
    },
    Preview {
        asset_id: String,
        platform_id: String,
        frames: Vec<u32>,
    },
}

#[derive(Debug, Clone)]
pub struct CleanScanBatch {
    pub work: Vec<CleanScanWork>,
    pub finished: bool,
    pub progress: CleanScanProgress,
}

#[derive(Debug, Clone)]
pub struct CleanPartChunk {
    pub part: u32,
    pub offset: u64,
    pub part_size: u64,
    pub last: bool,
}

#[derive(Debug, Clone)]
pub enum CleanScanInput {
    Chunk {
        at: CleanPartChunk,
        bytes: Vec<u8>,
    },
    CompareChunk {
        at: CleanPartChunk,
        bytes: Vec<u8>,
        reference_bytes: Vec<u8>,
    },
    Preview {
        frame: u32,
        width: u32,
        height: u32,
        layout: CleanPixelLayout,
        pixels: Vec<u8>,
    },
    Unreadable,
    Changed,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum CleanGroupListKind {
    Identical,
    LookAlike,
    ScreenLookAlike,
    VideoLookAlike,
    SoftShots,
}

#[derive(Debug, Clone)]
pub struct CleanGroupMember {
    pub item: CleanQueueItem,
    pub suggested: CleanDecision,
    pub current: Option<CleanDecision>,
}

#[derive(Debug, Clone)]
pub struct CleanGroup {
    pub group_id: String,
    pub members: Vec<CleanGroupMember>,
    pub reclaimable_bytes: i64,
    pub best_shot: Option<String>,
}

#[derive(Debug, Clone)]
pub struct CleanGroupList {
    pub groups: Vec<CleanGroup>,
    pub not_scanned: u32,
}

#[derive(Debug, Clone)]
pub struct CleanGroupResolution {
    pub session_id: String,
    pub kept: u32,
    pub removed: u32,
}

impl From<CleanScanKind> for ScanKind {
    fn from(kind: CleanScanKind) -> Self {
        match kind {
            CleanScanKind::Identical => Self::Identical,
            CleanScanKind::LookAlike => Self::LookAlike,
            CleanScanKind::ScreenLookAlike => Self::ScreenLookAlike,
            CleanScanKind::VideoLookAlike => Self::VideoLookAlike,
            CleanScanKind::SoftShots => Self::SoftShots,
        }
    }
}

impl From<CleanGroupListKind> for GroupListKind {
    fn from(kind: CleanGroupListKind) -> Self {
        match kind {
            CleanGroupListKind::Identical => Self::Identical,
            CleanGroupListKind::LookAlike => Self::LookAlike,
            CleanGroupListKind::ScreenLookAlike => Self::ScreenLookAlike,
            CleanGroupListKind::VideoLookAlike => Self::VideoLookAlike,
            CleanGroupListKind::SoftShots => Self::SoftShots,
        }
    }
}

impl From<ScanProgress> for CleanScanProgress {
    fn from(progress: ScanProgress) -> Self {
        Self {
            finished: progress.finished,
            total: progress.total,
        }
    }
}

impl From<ScanStarted> for CleanScanStarted {
    fn from(started: ScanStarted) -> Self {
        Self {
            scan_id: started.scan_id,
            progress: started.progress.into(),
        }
    }
}

impl From<ScanWork> for CleanScanWork {
    fn from(work: ScanWork) -> Self {
        match work {
            ScanWork::Hash {
                asset_id,
                platform_id,
                part_count,
            } => Self::Hash {
                asset_id,
                platform_id,
                part_count,
            },
            ScanWork::Compare {
                asset_id,
                platform_id,
                reference_id,
                reference_platform_id,
                part_count,
            } => Self::Compare {
                asset_id,
                platform_id,
                reference_id,
                reference_platform_id,
                part_count,
            },
            ScanWork::Preview {
                asset_id,
                platform_id,
                frames,
            } => Self::Preview {
                asset_id,
                platform_id,
                frames,
            },
        }
    }
}

impl From<ScanBatch> for CleanScanBatch {
    fn from(batch: ScanBatch) -> Self {
        Self {
            work: batch.work.into_iter().map(CleanScanWork::from).collect(),
            finished: batch.finished,
            progress: batch.progress.into(),
        }
    }
}

impl From<CleanPartChunk> for PartChunk {
    fn from(chunk: CleanPartChunk) -> Self {
        Self {
            part: chunk.part,
            offset: chunk.offset,
            part_size: chunk.part_size,
            last: chunk.last,
        }
    }
}

impl From<CleanScanInput> for ScanInput {
    fn from(input: CleanScanInput) -> Self {
        match input {
            CleanScanInput::Chunk { at, bytes } => Self::Chunk { at: at.into(), bytes },
            CleanScanInput::CompareChunk {
                at,
                bytes,
                reference_bytes,
            } => Self::CompareChunk {
                at: at.into(),
                bytes,
                reference_bytes,
            },
            CleanScanInput::Preview {
                frame,
                width,
                height,
                layout,
                pixels,
            } => Self::Preview {
                frame,
                preview: Preview {
                    width,
                    height,
                    layout: layout.into(),
                    pixels,
                },
            },
            CleanScanInput::Unreadable => Self::Unreadable,
            CleanScanInput::Changed => Self::Changed,
        }
    }
}

impl From<GroupMember> for CleanGroupMember {
    fn from(member: GroupMember) -> Self {
        Self {
            item: member.item.into(),
            suggested: member.suggested.into(),
            current: member.current.map(CleanDecision::from),
        }
    }
}

impl From<Group> for CleanGroup {
    fn from(group: Group) -> Self {
        Self {
            group_id: group.group_id,
            members: group.members.into_iter().map(CleanGroupMember::from).collect(),
            reclaimable_bytes: group.reclaimable_bytes,
            best_shot: group.best_shot,
        }
    }
}

impl From<GroupList> for CleanGroupList {
    fn from(list: GroupList) -> Self {
        Self {
            groups: list.groups.into_iter().map(CleanGroup::from).collect(),
            not_scanned: list.not_scanned,
        }
    }
}

impl From<GroupResolution> for CleanGroupResolution {
    fn from(resolution: GroupResolution) -> Self {
        Self {
            session_id: resolution.session_id,
            kept: resolution.kept,
            removed: resolution.removed,
        }
    }
}

fn failure(code: &str, message: &str) -> CleanFailure {
    CleanFailure {
        code: code.to_owned(),
        message: message.to_owned(),
        count: None,
    }
}

impl From<ScanRefusal> for CleanFailure {
    fn from(refusal: ScanRefusal) -> Self {
        match refusal {
            ScanRefusal::NoKinds => failure("clean.scan.no_kinds", "no scan kinds were given"),
            ScanRefusal::ScanRunning => failure("clean.scan.already_running", "a scan is already running"),
            ScanRefusal::UnknownScan => failure("clean.scan.unknown", "no such scan"),
            ScanRefusal::ScanCancelled => failure("command.cancelled", "the scan was cancelled"),
            ScanRefusal::ScanFinished => failure("clean.scan.finished", "the scan has finished"),
            ScanRefusal::UnknownItem => failure("clean.scan.unknown_item", "the item was not handed out by this scan"),
            ScanRefusal::TooLarge => failure("clean.scan.too_large", "the input is larger than allowed"),
        }
    }
}

impl From<GroupRefusal> for CleanFailure {
    fn from(refusal: GroupRefusal) -> Self {
        match refusal {
            GroupRefusal::ScanNotRun => failure("clean.group.scan_not_run", "no scan for this list has run"),
            GroupRefusal::UnknownGroup => failure("clean.group.unknown", "no such group"),
            GroupRefusal::GroupClosed => failure("clean.group.closed", "the group is closed"),
            GroupRefusal::NoKeeper => failure("clean.group.no_keeper", "a group must keep at least one member"),
            GroupRefusal::NotAMember => failure("clean.group.not_a_member", "the item is not in the group"),
            GroupRefusal::ItemLocked => failure("clean.decision.item_locked", "an item is in a pending batch"),
        }
    }
}
