#![allow(clippy::unwrap_used, clippy::expect_used, clippy::panic)]

use brick_clean_domain::api::engine::CleanEngine;

fn path(dir: &tempfile::TempDir) -> String {
    dir.path().join("clean.db").to_string_lossy().into_owned()
}

fn open(dir: &tempfile::TempDir, key: u8) -> Result<CleanEngine, String> {
    CleanEngine::open(path(dir), vec![key; 32]).map_err(|failure| failure.code)
}

#[test]
fn a_database_reopens_with_its_key_and_reports_the_same_schema() {
    let dir = tempfile::tempdir().unwrap();
    let first = open(&dir, 1).unwrap().engine_info().unwrap();
    let second = open(&dir, 1).unwrap().engine_info().unwrap();
    assert_eq!(first.schema_version, second.schema_version);
    assert!(first.schema_version >= 1);
}

#[test]
fn a_wrong_or_malformed_key_fails_with_a_stable_code() {
    let dir = tempfile::tempdir().unwrap();
    drop(open(&dir, 1).unwrap());
    assert_eq!(open(&dir, 2).err().as_deref(), Some("storage.wrong_key"));
    assert_eq!(
        CleanEngine::open(path(&dir), vec![1; 5])
            .err()
            .map(|f| f.code)
            .as_deref(),
        Some("storage.invalid_key")
    );
}

#[test]
fn every_command_belongs_to_the_core_or_clean_namespace() {
    let dir = tempfile::tempdir().unwrap();
    let names = open(&dir, 1).unwrap().command_names();
    assert!(names.iter().any(|n| n == "core.engine.info"));
    assert!(names.iter().all(|n| n.starts_with("core.") || n.starts_with("clean.")));
}
