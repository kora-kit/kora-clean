use super::easy_wins::CleanPixelLayout;
use super::engine::CleanFailure;
use super::review::CleanQueueItem;
use crate::commands::{BurstFrame, BurstFrameInput, BurstPicker, BurstRefusal, BurstResolution, Preview};

#[derive(Debug, Clone)]
pub struct CleanBurstPreview {
    pub width: u32,
    pub height: u32,
    pub layout: CleanPixelLayout,
    pub pixels: Vec<u8>,
}

#[derive(Debug, Clone)]
pub struct CleanBurstFrameInput {
    pub platform_id: String,
    pub user_picked: bool,
    pub captured_at_ms: i64,
    pub pixel_width: i64,
    pub pixel_height: i64,
    pub byte_size: Option<i64>,
    pub preview: Option<CleanBurstPreview>,
}

#[derive(Debug, Clone)]
pub struct CleanBurstFrame {
    pub item: CleanQueueItem,
    pub user_picked: bool,
    pub suggest_keep: bool,
}

#[derive(Debug, Clone)]
pub struct CleanBurstPicker {
    pub representative: CleanQueueItem,
    pub frames: Vec<CleanBurstFrame>,
    pub best_shot: Option<String>,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct CleanBurstResolution {
    pub kept: u32,
    pub removed: u32,
}

impl From<CleanBurstFrameInput> for BurstFrameInput {
    fn from(frame: CleanBurstFrameInput) -> Self {
        Self {
            platform_id: frame.platform_id,
            user_picked: frame.user_picked,
            captured_at_ms: frame.captured_at_ms,
            pixel_width: frame.pixel_width,
            pixel_height: frame.pixel_height,
            byte_size: frame.byte_size,
            preview: frame.preview.map(|preview| Preview {
                width: preview.width,
                height: preview.height,
                layout: preview.layout.into(),
                pixels: preview.pixels,
            }),
        }
    }
}

impl From<BurstFrame> for CleanBurstFrame {
    fn from(frame: BurstFrame) -> Self {
        Self {
            item: frame.item.into(),
            user_picked: frame.user_picked,
            suggest_keep: frame.suggest_keep,
        }
    }
}

impl From<BurstPicker> for CleanBurstPicker {
    fn from(picker: BurstPicker) -> Self {
        Self {
            representative: picker.representative.into(),
            frames: picker.frames.into_iter().map(CleanBurstFrame::from).collect(),
            best_shot: picker.best_shot,
        }
    }
}

impl From<BurstResolution> for CleanBurstResolution {
    fn from(resolution: BurstResolution) -> Self {
        Self {
            kept: resolution.kept,
            removed: resolution.removed,
        }
    }
}

impl From<BurstRefusal> for CleanFailure {
    fn from(refusal: BurstRefusal) -> Self {
        let code = match refusal {
            BurstRefusal::Review(refusal) => return refusal.into(),
            BurstRefusal::NotABurst => "clean.burst.not_a_burst",
            BurstRefusal::BurstDecidedRemove => "clean.burst.decided_remove",
            BurstRefusal::TooManyFrames => "clean.burst.too_many_frames",
            BurstRefusal::NotAFrame => "clean.burst.not_a_frame",
        };
        Self {
            code: code.to_owned(),
            message: "the burst picker refused".to_owned(),
            count: None,
        }
    }
}
