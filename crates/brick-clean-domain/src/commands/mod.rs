mod library;

use brick_engine::{CommandBus, CommandError, SharedStore};

pub use library::{
    AccessLevel, AssetMetadata, CompoundKind, LibraryRefusal, LibraryStatus, MAX_PAGE_ITEMS, MediaKind,
    ReadLibraryStatus, SyncCounts, SyncLibraryPage,
};

pub fn register(bus: &mut CommandBus, store: &SharedStore) -> Result<(), CommandError> {
    library::register(bus, store)
}
