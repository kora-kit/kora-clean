import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/library_access/domain/library_access.dart';
import 'package:brick_clean/features/library_access/domain/library_failure.dart';
import 'package:brick_clean/features/library_access/domain/library_item.dart';
import 'package:brick_clean/features/library_access/domain/library_repository.dart';
import 'package:brick_clean/features/library_access/domain/library_status.dart';
import 'package:brick_clean/src/rust/api/engine.dart' as rust;
import 'package:brick_clean/src/rust/api/library.dart' as rust;

class BridgeLibraryRepository implements LibraryRepository {
  const new(this._engine);

  final Future<rust.CleanEngine> Function() _engine;

  @override
  Future<Result<LibraryStatus, LibraryFailure>> status() {
    return _guard(() async {
      final status = await (await _engine()).libraryStatus();
      return LibraryStatus(
        generation: status.generation,
        syncComplete: status.syncComplete,
        availablePhotos: status.availablePhotos,
        availableVideos: status.availableVideos,
      );
    });
  }

  @override
  Future<Result<SyncCounts, LibraryFailure>> syncPage({
    required int generation,
    required LibraryAccess access,
    required List<LibraryItem> items,
    required bool last,
  }) {
    return _guard(() async {
      final counts = await (await _engine()).syncLibraryPage(
        page: rust.CleanSyncPage(
          generation: generation,
          access: _access(access),
          items: items.map(_item).toList(growable: false),
          last: last,
        ),
      );
      return SyncCounts(
        added: counts.added,
        changed: counts.changed,
        unavailable: counts.unavailable,
      );
    });
  }

  Future<Result<T, LibraryFailure>> _guard<T>(Future<T> Function() call) async {
    try {
      return Ok(await call());
    } on rust.CleanFailure catch (failure) {
      return Err(_toFailure(failure.code));
    }
  }

  static rust.CleanAccessLevel _access(LibraryAccess access) =>
      switch (access) {
        LibraryAccess.notAsked => rust.CleanAccessLevel.none,
        LibraryAccess.denied => rust.CleanAccessLevel.denied,
        LibraryAccess.restricted => rust.CleanAccessLevel.restricted,
        LibraryAccess.partial => rust.CleanAccessLevel.partial,
        LibraryAccess.full => rust.CleanAccessLevel.full,
      };

  static rust.CleanAssetMetadata _item(LibraryItem item) =>
      rust.CleanAssetMetadata(
        platformId: item.platformId,
        mediaKind: switch (item.kind) {
          MediaKind.photo => rust.CleanMediaKind.photo,
          MediaKind.video => rust.CleanMediaKind.video,
        },
        compoundKind: switch (item.compound) {
          CompoundKind.single => rust.CleanCompoundKind.single,
          CompoundKind.livePair => rust.CleanCompoundKind.livePair,
          CompoundKind.burst => rust.CleanCompoundKind.burst,
          CompoundKind.rawPair => rust.CleanCompoundKind.rawPair,
          CompoundKind.motionPhoto => rust.CleanCompoundKind.motionPhoto,
        },
        partCount: item.partCount,
        capturedAtMs: item.capturedAt.millisecondsSinceEpoch,
        pixelWidth: item.pixelWidth,
        pixelHeight: item.pixelHeight,
        durationSeconds: item.duration == null
            ? null
            : item.duration!.inMicroseconds / Duration.microsecondsPerSecond,
        byteSize: item.byteSize,
        onDevice: item.onDevice,
        screenCapture: item.screenCapture,
        burstKey: item.burstKey,
        favourite: item.favourite,
      );

  static LibraryFailure _toFailure(String code) => switch (code) {
    'storage.wrong_key' || 'storage.invalid_key' => const LibraryLocked(),
    'storage.database_newer' => const LibraryNewerData(),
    'clean.library.invalid_page' => const LibraryInvalidPage(),
    'clean.library.stale_generation' => const LibraryStaleGeneration(),
    _ => LibraryUnexpected(code),
  };
}
