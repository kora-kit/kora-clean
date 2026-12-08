import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/library_access/domain/library_access.dart';
import 'package:brick_clean/features/library_access/domain/library_failure.dart';
import 'package:brick_clean/features/library_access/domain/library_item.dart';
import 'package:brick_clean/features/library_access/domain/library_repository.dart';
import 'package:brick_clean/features/library_access/domain/library_status.dart';

class MemoryLibraryRepository implements LibraryRepository {
  new({this.failure});

  LibraryFailure? failure;
  final Map<String, (LibraryItem, int)> _items = {};
  int _generation = 0;
  bool _complete = true;

  @override
  Future<Result<LibraryStatus, LibraryFailure>> status() async {
    final failure = this.failure;
    if (failure != null) return Err(failure);
    final available = _items.values
        .where((entry) => entry.$2 >= 0)
        .map((entry) => entry.$1);
    return Ok(
      LibraryStatus(
        generation: _generation,
        syncComplete: _complete,
        availablePhotos: available
            .where((item) => item.kind == MediaKind.photo)
            .length,
        availableVideos: available
            .where((item) => item.kind == MediaKind.video)
            .length,
      ),
    );
  }

  @override
  Future<Result<SyncCounts, LibraryFailure>> syncPage({
    required int generation,
    required LibraryAccess access,
    required List<LibraryItem> items,
    required bool last,
  }) async {
    final failure = this.failure;
    if (failure != null) return Err(failure);
    final continuing = generation == _generation && !_complete;
    if (!continuing && generation != _generation + 1) {
      return const Err(LibraryStaleGeneration());
    }
    var added = 0;
    var changed = 0;
    for (final item in items) {
      final stored = _items[item.platformId];
      if (stored == null || stored.$2 < 0) {
        added++;
      } else if (stored.$1 != item) {
        changed++;
      }
      _items[item.platformId] = (item, generation);
    }
    var unavailable = 0;
    if (last) {
      for (final entry in _items.entries.toList()) {
        final (item, seen) = entry.value;
        if (seen >= 0 && seen < generation) {
          _items[entry.key] = (item, -1);
          unavailable++;
        }
      }
    }
    _generation = generation;
    _complete = last;
    return Ok(
      SyncCounts(added: added, changed: changed, unavailable: unavailable),
    );
  }
}
