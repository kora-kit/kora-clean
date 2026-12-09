use super::engine::CleanFailure;
use crate::commands::{
    ConversionKind, ConversionPlan, ConversionRecorded, ConversionRefusal, ConversionReport, NewItemProtection,
    NotConvertible,
};

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum CleanConversionKind {
    VideoCompression,
    PairedStill,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct CleanConversionPlan {
    pub plan_id: String,
    pub original_size: Option<i64>,
    pub estimated_size: Option<i64>,
    pub video_bitrate: u32,
    pub short_side: u32,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum CleanConversionReport {
    Written { platform_id: String, byte_size: i64 },
    Failed { code: String },
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum CleanNewItemProtection {
    Protected,
    WhenSynced,
}

impl From<NewItemProtection> for CleanNewItemProtection {
    fn from(protection: NewItemProtection) -> Self {
        match protection {
            NewItemProtection::Protected => Self::Protected,
            _ => Self::WhenSynced,
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct CleanConversionRecorded {
    pub written: bool,
    pub tray_count: u32,
}

impl From<CleanConversionKind> for ConversionKind {
    fn from(kind: CleanConversionKind) -> Self {
        match kind {
            CleanConversionKind::VideoCompression => Self::VideoCompression,
            CleanConversionKind::PairedStill => Self::PairedStill,
        }
    }
}

impl From<CleanConversionReport> for ConversionReport {
    fn from(report: CleanConversionReport) -> Self {
        match report {
            CleanConversionReport::Written { platform_id, byte_size } => Self::Written { platform_id, byte_size },
            CleanConversionReport::Failed { code } => Self::Failed { code },
        }
    }
}

impl From<ConversionPlan> for CleanConversionPlan {
    fn from(plan: ConversionPlan) -> Self {
        Self {
            plan_id: plan.plan_id,
            original_size: plan.original_size,
            estimated_size: plan.estimated_size,
            video_bitrate: plan.video_bitrate,
            short_side: plan.short_side,
        }
    }
}

impl From<ConversionRecorded> for CleanConversionRecorded {
    fn from(recorded: ConversionRecorded) -> Self {
        Self {
            written: recorded.written,
            tray_count: recorded.tray_count,
        }
    }
}

impl From<ConversionRefusal> for CleanFailure {
    fn from(refusal: ConversionRefusal) -> Self {
        let code = match refusal {
            ConversionRefusal::Review(refusal) => return refusal.into(),
            ConversionRefusal::NotOnDevice => "clean.conversion.not_on_device",
            ConversionRefusal::NotConvertible(NotConvertible::WrongKind) => "clean.conversion.wrong_kind",
            ConversionRefusal::NotConvertible(NotConvertible::LittleToGain) => "clean.conversion.little_to_gain",
            ConversionRefusal::NotConvertible(NotConvertible::UnknownSize) => "clean.conversion.unknown_size",
            ConversionRefusal::NotEnoughSpace => "clean.conversion.not_enough_space",
            ConversionRefusal::UnknownPlan => "clean.conversion.unknown_plan",
            ConversionRefusal::AlreadyRecorded => "clean.conversion.already_recorded",
            ConversionRefusal::NewItemNotSmaller => "clean.conversion.not_smaller",
            ConversionRefusal::InvalidReport => "clean.conversion.invalid_report",
            ConversionRefusal::NotWritten => "clean.conversion.not_written",
        };
        Self {
            code: code.to_owned(),
            message: "the conversion was refused".to_owned(),
            count: None,
        }
    }
}
