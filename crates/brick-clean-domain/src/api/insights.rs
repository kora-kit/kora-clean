use super::engine::CleanFailure;
use crate::commands::{ExportRefusal, ExportedData, WidgetSnapshot};

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct CleanWidgetSnapshot {
    pub year: i32,
    pub month: u32,
    pub left: u32,
    pub reviewed: u32,
    pub current_streak: u32,
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct CleanExport {
    pub json: String,
    pub byte_size: u64,
}

impl From<WidgetSnapshot> for CleanWidgetSnapshot {
    fn from(snapshot: WidgetSnapshot) -> Self {
        Self {
            year: snapshot.year,
            month: snapshot.month,
            left: snapshot.left,
            reviewed: snapshot.reviewed,
            current_streak: snapshot.current_streak,
        }
    }
}

impl From<ExportedData> for CleanExport {
    fn from(data: ExportedData) -> Self {
        Self {
            json: data.json,
            byte_size: data.byte_size,
        }
    }
}

impl From<ExportRefusal> for CleanFailure {
    fn from(refusal: ExportRefusal) -> Self {
        match refusal {
            ExportRefusal::NotWritable => Self {
                code: "clean.export.not_writable".to_owned(),
                message: "the export could not be written".to_owned(),
                count: None,
            },
        }
    }
}
