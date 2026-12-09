import 'dart:io';

import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/library_access/data/bridge_library_repository.dart';
import 'package:brick_clean/features/library_access/data/memory_photo_library_gateway.dart';
import 'package:brick_clean/features/library_access/domain/library_access.dart';
import 'package:brick_clean/features/library_access/domain/library_syncer.dart';
import 'package:brick_clean/features/review/data/bridge_review_repository.dart';
import 'package:brick_clean/features/review/data/memory_media_remover.dart';
import 'package:brick_clean/features/review/domain/removal_batch.dart';
import 'package:brick_clean/features/review/domain/review_failure.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/domain/tray_committer.dart';
import 'package:brick_clean/src/rust/api/engine.dart' show CleanEngine;
import 'package:brick_clean/src/rust/frb_generated.dart';
import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart';
import 'package:flutter_test/flutter_test.dart';

import '../test/support/library_fixtures.dart';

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

void main() {
  late Directory directory;
  late Future<CleanEngine> engine;
  late BridgeReviewRepository repository;
  late MemoryPhotoLibraryGateway gateway;

  setUpAll(() async {
    await RustLib.init(externalLibrary: ExternalLibrary.open(_libraryPath()));
  });

  setUp(() async {
    directory = Directory.systemTemp.createTempSync('brick_clean_review');
    engine = CleanEngine.open(
      databasePath: '${directory.path}/clean.db',
      key: List.filled(32, 9),
    );
    gateway = MemoryPhotoLibraryGateway(
      access: LibraryAccess.full,
      items: mixedLibrary(photos: 4, videos: 2),
    );
    _ok(
      await LibrarySyncer(
        gateway,
        BridgeLibraryRepository(() => engine),
      ).sync(LibraryAccess.full),
    );
    repository = BridgeReviewRepository(() => engine);
  });

  tearDown(() => directory.deleteSync(recursive: true));

  test('a month queue keeps its month through the engine', () async {
    final first = gateway.items.first.capturedAt.toLocal();
    final target = ReviewTarget(
      queue: ReviewQueue.month(year: first.year, month: first.month),
      filter: MediaFilter.photos,
    );
    final snapshot = _ok(await repository.start(target));
    expect(snapshot.target, target);
    expect(snapshot.next, isNotEmpty);
  });

  test(
    'decide, undo and commit through the engine remove only the tray',
    () async {
      const target = ReviewTarget(
        queue: ReviewQueue.newest(),
        filter: MediaFilter.all,
      );
      var snapshot = _ok(await repository.start(target));
      final session = snapshot.sessionId;
      final removed = snapshot.next.first;
      snapshot = _ok(
        await repository.record(session, removed.assetId, Decision.remove),
      );
      snapshot = _ok(
        await repository.record(
          session,
          snapshot.next.first.assetId,
          Decision.remove,
        ),
      );
      snapshot = _ok(await repository.undo(session)).snapshot;
      expect(snapshot.tray.count, 1);
      final remover = MemoryMediaRemover(
        library: gateway.items.map((item) => item.platformId),
      );
      final result = _ok(
        await TrayCommitter(repository, remover).commit(session),
      );
      expect(result.outcome, BatchOutcome.allRemoved);
      expect(remover.requests.single, [removed.platformId]);
      expect(await repository.undo(session), isA<Err<Object, ReviewFailure>>());
    },
  );

  test(
    'a decision on an item in a pending batch is refused as locked',
    () async {
      const target = ReviewTarget(
        queue: ReviewQueue.oldest(),
        filter: MediaFilter.all,
      );
      final snapshot = _ok(await repository.start(target));
      final item = snapshot.next.first;
      _ok(
        await repository.record(
          snapshot.sessionId,
          item.assetId,
          Decision.remove,
        ),
      );
      _ok(await repository.prepare(snapshot.sessionId));
      final refused = await repository.record(
        snapshot.sessionId,
        item.assetId,
        Decision.keep,
      );
      expect(
        refused,
        isA<Err<Object, ReviewFailure>>().having(
          (err) => err.failure,
          'failure',
          isA<ReviewItemLocked>(),
        ),
      );
    },
  );

  test('a bulk action is undone in one step through the engine', () async {
    final snapshot = _ok(
      await repository.start(
        const ReviewTarget(
          queue: ReviewQueue.newest(),
          filter: MediaFilter.all,
        ),
      ),
    );
    final ids = _ok(await repository.queueItems(snapshot.sessionId))
        .map((item) => item.assetId)
        .toList();
    final bulk = _ok(
      await repository.recordMany(snapshot.sessionId, ids, Decision.remove),
    );
    expect(bulk.snapshot.tray.count, ids.length);
    final undone = _ok(await repository.undo(snapshot.sessionId));
    expect(undone.reversed, ids.length);
    expect(undone.snapshot.tray.count, 0);
  });

  test('a protected item leaves the tray through the engine', () async {
    final snapshot = _ok(
      await repository.start(
        const ReviewTarget(
          queue: ReviewQueue.newest(),
          filter: MediaFilter.all,
        ),
      ),
    );
    final item = snapshot.next.first;
    _ok(
      await repository.record(
        snapshot.sessionId,
        item.assetId,
        Decision.remove,
      ),
    );
    final outcome = _ok(
      await repository.setProtected([item.assetId], protected: true),
    );
    expect(outcome.leftTray, 1);
    final tray = _ok(await repository.trayItems(snapshot.sessionId));
    expect(tray, isEmpty);
  });
}
