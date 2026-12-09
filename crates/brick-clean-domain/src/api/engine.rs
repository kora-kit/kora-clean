use std::path::Path;

use brick_engine::{Engine, EngineError, GetEngineInfo, StorageKey};
use flutter_rust_bridge::frb;

use super::burst::{CleanBurstFrameInput, CleanBurstPicker, CleanBurstResolution};
use super::conversion::{
    CleanConversionKind, CleanConversionPlan, CleanConversionRecorded, CleanConversionReport, CleanNewItemProtection,
};
use super::easy_wins::{
    CleanGroupList, CleanGroupListKind, CleanGroupResolution, CleanScanBatch, CleanScanInput, CleanScanKind,
    CleanScanProgress, CleanScanStarted,
};
use super::insights::{CleanExport, CleanWidgetSnapshot};
use super::library::{CleanLibraryStatus, CleanSyncCounts, CleanSyncPage};
use super::review::{
    CleanAlbumUpdate, CleanBatchResult, CleanBulkOutcome, CleanDecision, CleanMediaFilter, CleanMonthCount,
    CleanPendingBatch, CleanPreparedBatch, CleanProtectOutcome, CleanQueue, CleanQueueItem, CleanSessionSnapshot,
    CleanStats, CleanUndoOutcome,
};
use crate::commands::{
    CancelScan, CloseSession, DismissGroup, ExportData, ListGroups, ListMonths, ListPendingBatches, ListQueue,
    ListTray, ListTrayFrames, LocalClock, MarkFramesGone, NextScanWork, OpenBurst, PlanConversion, PrepareBatch,
    ProtectNewItem, ReadLibraryStatus, ReadStats, ReadWidgetSnapshot, RecordConversion, RecordDecision,
    RecordDecisions, ResolveBurst, ResolveGroup, ResumeSession, SetProtected, SettleBatch, StartScan, StartSession,
    SubmitScanInput, SyncLibraryPage, UndoDecision, register,
};
use crate::schema::CLEAN_SCHEMA;

#[derive(Debug, Clone)]
pub struct CleanFailure {
    pub code: String,
    pub message: String,
    pub count: Option<u32>,
}

impl From<EngineError> for CleanFailure {
    fn from(error: EngineError) -> Self {
        Self {
            code: error.code().to_owned(),
            message: error.to_string(),
            count: None,
        }
    }
}

#[derive(Debug, Clone)]
pub struct CleanEngineInfo {
    pub version: String,
    pub schema_version: u32,
}

#[frb(opaque)]
pub struct CleanEngine {
    engine: Engine,
}

impl CleanEngine {
    pub fn open(database_path: String, key: Vec<u8>) -> Result<CleanEngine, CleanFailure> {
        let key = StorageKey::from_bytes(&key).map_err(EngineError::from)?;
        let engine = Engine::builder()
            .schema(CLEAN_SCHEMA)
            .commands(register)
            .open(Path::new(&database_path), &key)?;
        Ok(Self { engine })
    }

    pub fn engine_info(&self) -> Result<CleanEngineInfo, CleanFailure> {
        let info = self.engine.dispatch(GetEngineInfo)?;
        Ok(CleanEngineInfo {
            version: info.version,
            schema_version: info.schema_version,
        })
    }

    pub fn sync_library_page(&self, page: CleanSyncPage) -> Result<CleanSyncCounts, CleanFailure> {
        Ok(self.engine.dispatch(SyncLibraryPage::from(page))??.into())
    }

    pub fn library_status(&self) -> Result<CleanLibraryStatus, CleanFailure> {
        Ok(self.engine.dispatch(ReadLibraryStatus)?.into())
    }

    pub fn start_session(
        &self,
        queue: CleanQueue,
        filter: CleanMediaFilter,
        album_members: Vec<String>,
    ) -> Result<CleanSessionSnapshot, CleanFailure> {
        let command = StartSession {
            queue: queue.into(),
            filter: filter.into(),
            album_members,
        };
        Ok(self.engine.dispatch(command)??.into())
    }

    pub fn resume_session(
        &self,
        session_id: String,
        album: CleanAlbumUpdate,
    ) -> Result<CleanSessionSnapshot, CleanFailure> {
        let command = ResumeSession {
            session_id,
            album: album.into(),
        };
        Ok(self.engine.dispatch(command)??.into())
    }

    pub fn record_decisions(
        &self,
        session_id: String,
        asset_ids: Vec<String>,
        decision: CleanDecision,
    ) -> Result<CleanBulkOutcome, CleanFailure> {
        let command = RecordDecisions {
            session_id,
            asset_ids,
            value: decision.into(),
        };
        Ok(self.engine.dispatch(command)??.into())
    }

    pub fn queue_items(&self, session_id: String) -> Result<Vec<CleanQueueItem>, CleanFailure> {
        let items = self.engine.dispatch(ListQueue { session_id })??;
        Ok(items.into_iter().map(CleanQueueItem::from).collect())
    }

    pub fn list_months(
        &self,
        filter: CleanMediaFilter,
        offset_minutes: i32,
    ) -> Result<Vec<CleanMonthCount>, CleanFailure> {
        let command = ListMonths {
            filter: filter.into(),
            offset_minutes,
        };
        let months = self.engine.dispatch(command)??;
        Ok(months.into_iter().map(CleanMonthCount::from).collect())
    }

    pub fn set_protected(&self, asset_ids: Vec<String>, protected: bool) -> Result<CleanProtectOutcome, CleanFailure> {
        Ok(self.engine.dispatch(SetProtected { asset_ids, protected })??.into())
    }

    pub fn close_session(&self, session_id: String) -> Result<(), CleanFailure> {
        Ok(self.engine.dispatch(CloseSession { session_id })??)
    }

    pub fn record_decision(
        &self,
        session_id: String,
        asset_id: String,
        decision: CleanDecision,
    ) -> Result<CleanSessionSnapshot, CleanFailure> {
        let command = RecordDecision {
            session_id,
            asset_id,
            value: decision.into(),
        };
        Ok(self.engine.dispatch(command)??.into())
    }

    pub fn undo_decision(&self, session_id: String) -> Result<CleanUndoOutcome, CleanFailure> {
        Ok(self.engine.dispatch(UndoDecision { session_id })??.into())
    }

    pub fn tray_items(&self, session_id: String) -> Result<Vec<CleanQueueItem>, CleanFailure> {
        let items = self.engine.dispatch(ListTray { session_id })??;
        Ok(items.into_iter().map(CleanQueueItem::from).collect())
    }

    pub fn prepare_batch(
        &self,
        session_id: String,
        per_request_limit: Option<u32>,
        batch_size: Option<u32>,
    ) -> Result<CleanPreparedBatch, CleanFailure> {
        let command = PrepareBatch {
            session_id,
            per_request_limit,
            batch_size,
        };
        Ok(self.engine.dispatch(command)??.into())
    }

    pub fn settle_batch(
        &self,
        batch_id: String,
        gone_platform_ids: Vec<String>,
        failed: bool,
    ) -> Result<CleanBatchResult, CleanFailure> {
        let command = SettleBatch {
            batch_id,
            gone_platform_ids,
            failed,
        };
        Ok(self.engine.dispatch(command)??.into())
    }

    pub fn pending_batches(&self) -> Result<Vec<CleanPendingBatch>, CleanFailure> {
        let batches = self.engine.dispatch(ListPendingBatches)?;
        Ok(batches.into_iter().map(CleanPendingBatch::from).collect())
    }

    pub fn read_stats(&self, now_ms: i64, offset_minutes: i32) -> Result<CleanStats, CleanFailure> {
        let clock = LocalClock { now_ms, offset_minutes };
        Ok(self.engine.dispatch(ReadStats { clock })?.into())
    }

    pub fn plan_conversion(
        &self,
        session_id: String,
        asset_id: String,
        kind: CleanConversionKind,
        free_bytes: Option<i64>,
    ) -> Result<CleanConversionPlan, CleanFailure> {
        let command = PlanConversion {
            session_id,
            asset_id,
            kind: kind.into(),
            free_bytes,
        };
        Ok(self.engine.dispatch(command)??.into())
    }

    pub fn record_conversion(
        &self,
        plan_id: String,
        report: CleanConversionReport,
    ) -> Result<CleanConversionRecorded, CleanFailure> {
        let command = RecordConversion {
            plan_id,
            report: report.into(),
        };
        Ok(self.engine.dispatch(command)??.into())
    }

    pub fn open_burst(
        &self,
        session_id: String,
        burst_asset_id: String,
        frames: Vec<CleanBurstFrameInput>,
    ) -> Result<CleanBurstPicker, CleanFailure> {
        let command = OpenBurst {
            session_id,
            burst_asset_id,
            frames: frames.into_iter().map(Into::into).collect(),
        };
        Ok(self.engine.dispatch(command)??.into())
    }

    pub fn resolve_burst(
        &self,
        session_id: String,
        burst_asset_id: String,
        remove: Vec<String>,
    ) -> Result<CleanBurstResolution, CleanFailure> {
        let command = ResolveBurst {
            session_id,
            burst_asset_id,
            remove,
        };
        Ok(self.engine.dispatch(command)??.into())
    }

    pub fn protect_new_item(&self, plan_id: String) -> Result<CleanNewItemProtection, CleanFailure> {
        Ok(self.engine.dispatch(ProtectNewItem { plan_id })??.into())
    }

    pub fn tray_frames(&self, session_id: String) -> Result<Vec<String>, CleanFailure> {
        Ok(self.engine.dispatch(ListTrayFrames { session_id })??)
    }

    pub fn mark_frames_gone(&self, platform_ids: Vec<String>) -> Result<u32, CleanFailure> {
        Ok(self.engine.dispatch(MarkFramesGone { platform_ids })??)
    }

    pub fn widget_snapshot(&self, now_ms: i64, offset_minutes: i32) -> Result<CleanWidgetSnapshot, CleanFailure> {
        let clock = LocalClock { now_ms, offset_minutes };
        Ok(self.engine.dispatch(ReadWidgetSnapshot { clock })?.into())
    }

    pub fn export_data(&self, now_ms: i64, offset_minutes: i32) -> Result<CleanExport, CleanFailure> {
        let clock = LocalClock { now_ms, offset_minutes };
        Ok(self.engine.dispatch(ExportData { clock })??.into())
    }

    pub fn start_scan(&self, kinds: Vec<CleanScanKind>) -> Result<CleanScanStarted, CleanFailure> {
        let kinds = kinds.into_iter().map(Into::into).collect();
        Ok(self.engine.dispatch(StartScan { kinds })??.into())
    }

    pub fn next_scan_work(&self, scan_id: String, limit: u32) -> Result<CleanScanBatch, CleanFailure> {
        Ok(self.engine.dispatch(NextScanWork { scan_id, limit })??.into())
    }

    pub fn submit_scan_input(
        &self,
        scan_id: String,
        asset_id: String,
        input: CleanScanInput,
    ) -> Result<CleanScanProgress, CleanFailure> {
        let command = SubmitScanInput {
            scan_id,
            asset_id,
            input: input.into(),
        };
        Ok(self.engine.dispatch(command)??.into())
    }

    pub fn cancel_scan(&self, scan_id: String) -> Result<CleanScanProgress, CleanFailure> {
        Ok(self.engine.dispatch(CancelScan { scan_id })??.into())
    }

    pub fn list_groups(&self, kind: CleanGroupListKind) -> Result<CleanGroupList, CleanFailure> {
        Ok(self.engine.dispatch(ListGroups { kind: kind.into() })??.into())
    }

    pub fn resolve_group(&self, group_id: String, keep: Vec<String>) -> Result<CleanGroupResolution, CleanFailure> {
        Ok(self.engine.dispatch(ResolveGroup { group_id, keep })??.into())
    }

    pub fn dismiss_group(&self, group_id: String) -> Result<(), CleanFailure> {
        Ok(self.engine.dispatch(DismissGroup { group_id })??)
    }

    #[frb(sync)]
    pub fn command_names(&self) -> Vec<String> {
        self.engine.command_names().into_iter().map(str::to_owned).collect()
    }
}
