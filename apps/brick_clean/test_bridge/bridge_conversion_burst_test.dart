import 'dart:io';

import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/burst/data/bridge_burst_repository.dart';
import 'package:brick_clean/features/burst/domain/burst.dart';
import 'package:brick_clean/features/convert/data/bridge_conversion_repository.dart';
import 'package:brick_clean/features/convert/domain/conversion.dart';
import 'package:brick_clean/features/library_access/data/bridge_library_repository.dart';
import 'package:brick_clean/features/library_access/data/memory_photo_library_gateway.dart';
import 'package:brick_clean/features/library_access/domain/library_access.dart';
import 'package:brick_clean/features/library_access/domain/library_item.dart';
import 'package:brick_clean/features/library_access/domain/library_syncer.dart';
import 'package:brick_clean/features/review/data/bridge_review_repository.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/src/rust/api/engine.dart' show CleanEngine;
import 'package:brick_clean/src/rust/frb_generated.dart';
import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart';
import 'package:flutter_test/flutter_test.dart';

String _libraryPath() {
  final name = Platform.isMacOS
      ? 'libbrick_clean_domain.dylib'
      : Platform.isWindows
      ? 'brick_clean_domain.dll'
      : 'libbrick_clean_domain.so';
  return '../../target/debug/$name';
}

T _ok<T>(Result<T, Object> result) => switch (result) {
  Ok(:final value) => value,
  Err(:final failure) => throw StateError('$failure'),
};

final _video = LibraryItem(
  platformId: 'big-video',
  kind: MediaKind.video,
  capturedAt: DateTime.utc(2026),
  pixelWidth: 3840,
  pixelHeight: 2160,
  onDevice: true,
  duration: const Duration(minutes: 1),
  byteSize: 400000000,
);

final _burst = LibraryItem(
  platformId: 'burst',
  kind: MediaKind.photo,
  capturedAt: DateTime.utc(2026, 3),
  pixelWidth: 4000,
  pixelHeight: 3000,
  onDevice: true,
  compound: CompoundKind.burst,
  burstKey: 'k',
  byteSize: 3000000,
);

BurstFrameSample _frame(String id, {bool picked = false}) => BurstFrameSample(
  BurstFrameInfo(
    platformId: id,
    userPicked: picked,
    capturedAt: DateTime.utc(2026, 3),
    width: 4000,
    height: 3000,
  ),
  null,
);

void main() {
  late Directory directory;
  late Future<CleanEngine> engine;
  late String session;

  setUpAll(() async {
    await RustLib.init(externalLibrary: ExternalLibrary.open(_libraryPath()));
  });

  setUp(() async {
    directory = Directory.systemTemp.createTempSync('brick_clean_convert');
    engine = CleanEngine.open(
      databasePath: '${directory.path}/clean.db',
      key: List.filled(32, 4),
    );
    _ok(
      await LibrarySyncer(
        MemoryPhotoLibraryGateway(
          access: LibraryAccess.full,
          items: [_video, _burst],
        ),
        BridgeLibraryRepository(() => engine),
      ).sync(LibraryAccess.full),
    );
    final started = _ok(
      await BridgeReviewRepository(() => engine).start(
        const ReviewTarget(
          queue: ReviewQueue.oldest(),
          filter: MediaFilter.all,
        ),
      ),
    );
    session = started.sessionId;
  });

  tearDown(() => directory.deleteSync(recursive: true));

  Future<String> assetOf(String platformId) async {
    final items = _ok(
      await BridgeReviewRepository(() => engine).queueItems(session),
    );
    return items.firstWhere((i) => i.platformId == platformId).assetId;
  }

  test('a written conversion puts the original in the tray', () async {
    final repository = BridgeConversionRepository(() => engine);
    final plan = _ok(
      await repository.plan(
        sessionId: session,
        assetId: await assetOf('big-video'),
        kind: ConversionKind.videoCompression,
      ),
    );
    expect(plan.estimatedSize, lessThan(400000000 * 0.8));
    final tray = _ok(
      await repository.record(
        plan.planId,
        const ConverterWritten(platformId: 'small-video', byteSize: 90000000),
      ),
    );
    expect(tray, 1);
    expect(
      _ok(await repository.protectNewItem(plan.planId)),
      NewItemProtection.whenSynced,
    );
  });

  test('burst frames removed in the picker join the tray, never the '
      'representative', () async {
    final bursts = BridgeBurstRepository(() => engine);
    final burstId = await assetOf('burst');
    final picker = _ok(
      await bursts.open(
        sessionId: session,
        burstAssetId: burstId,
        frames: [_frame('burst'), _frame('f1', picked: true), _frame('f2')],
      ),
    );
    expect(picker.frames.map((f) => f.item.platformId), ['f1', 'f2']);
    final remove = [
      for (final f in picker.frames)
        if (!f.suggestKeep) f.item.assetId,
    ];
    expect(
      _ok(
        await bursts.resolve(
          sessionId: session,
          burstAssetId: burstId,
          remove: remove,
        ),
      ),
      1,
    );
    final tray = _ok(
      await BridgeReviewRepository(() => engine).trayItems(session),
    );
    expect(tray.map((i) => i.platformId), ['f2']);
    final review = BridgeReviewRepository(() => engine);
    expect(_ok(await review.trayFrames(session)), ['f2']);
    expect(_ok(await review.markFramesGone(['f2', 'burst'])), 1);
    expect(_ok(await review.trayItems(session)), isEmpty);
  });
}
