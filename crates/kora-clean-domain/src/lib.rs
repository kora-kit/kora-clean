pub mod api;
mod commands;
#[allow(
    unsafe_code,
    clippy::unwrap_used,
    clippy::expect_used,
    clippy::panic,
    clippy::unreachable,
    clippy::unimplemented,
    clippy::wildcard_imports,
    clippy::cognitive_complexity
)]
#[rustfmt::skip]
mod frb_generated;
mod schema;

pub use commands::MAX_PAGE_ITEMS;
pub use schema::CLEAN_SCHEMA;
