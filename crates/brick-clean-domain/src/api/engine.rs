use std::path::Path;

use brick_engine::{Engine, EngineError, GetEngineInfo, StorageKey};
use flutter_rust_bridge::frb;

use super::library::{CleanLibraryStatus, CleanSyncCounts, CleanSyncPage};
use crate::commands::{ReadLibraryStatus, SyncLibraryPage, register};
use crate::schema::CLEAN_SCHEMA;

#[derive(Debug, Clone)]
pub struct CleanFailure {
    pub code: String,
    pub message: String,
}

impl From<EngineError> for CleanFailure {
    fn from(error: EngineError) -> Self {
        Self {
            code: error.code().to_owned(),
            message: error.to_string(),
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

    #[frb(sync)]
    pub fn command_names(&self) -> Vec<String> {
        self.engine.command_names().into_iter().map(str::to_owned).collect()
    }
}
