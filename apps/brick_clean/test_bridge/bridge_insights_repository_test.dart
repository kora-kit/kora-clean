import 'dart:io';

import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/insights/data/bridge_insights_repository.dart';
import 'package:brick_clean/features/library_access/data/bridge_library_repository.dart';
import 'package:brick_clean/features/library_access/data/memory_photo_library_gateway.dart';
import 'package:brick_clean/features/library_access/domain/library_access.dart';
import 'package:brick_clean/features/library_access/domain/library_syncer.dart';
import 'package:brick_clean/features/review/data/bridge_review_repository.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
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

  setUpAll(() async {
    await RustLib.init(externalLibrary: ExternalLibrary.open(_libraryPath()));
  });

  setUp(() async {
    directory = Directory.systemTemp.createTempSync('brick_clean_insights');
    engine = CleanEngine.open(
      databasePath: '${directory.path}/clean.db',
      key: List.filled(32, 9),
    );
    _ok(
      await LibrarySyncer(
        MemoryPhotoLibraryGateway(
          access: LibraryAccess.full,
          items: [for (var i = 0; i < 3; i++) photoItem(i)],
        ),
        BridgeLibraryRepository(() => engine),
      ).sync(LibraryAccess.full),
    );
  });

  tearDown(() => directory.deleteSync(recursive: true));

  test(
    'a decision today starts a streak and the export names no item',
    () async {
      final review = BridgeReviewRepository(() => engine);
      final session = _ok(
        await review.start(
          const ReviewTarget(
            queue: ReviewQueue.oldest(),
            filter: MediaFilter.all,
          ),
        ),
      );
      _ok(
        await review.record(
          session.sessionId,
          session.next.first.assetId,
          Decision.keep,
        ),
      );
      final insights = BridgeInsightsRepository(() => engine);
      final now = DateTime.now();
      final stats = _ok(await insights.stats(now));
      expect(stats.reviewed, 1);
      expect(stats.currentStreak, 1);
      final export = _ok(await insights.export(now));
      expect(export.json, contains('"format_version": 1'));
      expect(export.json, isNot(contains('photo-')));
      final figures = _ok(await insights.widgetFigures(now));
      expect((figures.year, figures.month), (now.year, now.month));
    },
  );
}
