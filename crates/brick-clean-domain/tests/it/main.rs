#![allow(clippy::unwrap_used, clippy::expect_used, clippy::panic)]

mod bursts;
mod conversions;
mod easy_wins;
mod engine;
mod insights;
mod library;
mod look_alike;
mod queues;
mod review;

use brick_clean_domain::api::engine::CleanEngine;

pub fn path(dir: &tempfile::TempDir) -> String {
    dir.path().join("clean.db").to_string_lossy().into_owned()
}

pub fn open(dir: &tempfile::TempDir, key: u8) -> Result<CleanEngine, String> {
    CleanEngine::open(path(dir), vec![key; 32]).map_err(|failure| failure.code)
}
