import 'dart:async';
import 'dart:io';

import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/easy_wins/data/bridge_easy_wins_repository.dart';
import 'package:brick_clean/features/easy_wins/data/memory_media_reader.dart';
import 'package:brick_clean/features/easy_wins/domain/easy_wins_failure.dart';
import 'package:brick_clean/features/easy_wins/domain/scan.dart';
import 'package:brick_clean/features/easy_wins/domain/suggestion_scanner.dart';
import 'package:brick_clean/features/library_access/data/bridge_library_repository.dart';
import 'package:brick_clean/features/library_access/data/memory_photo_library_gateway.dart';
import 'package:brick_clean/features/library_access/domain/library_access.dart';
import 'package:brick_clean/features/library_access/domain/library_syncer.dart';
import 'package:brick_clean/features/review/data/bridge_review_repository.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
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

PreviewPixels _pattern(int seed) {
  const width = 64;
  const height = 48;
  final rgba = Uint8List(width * height * 4);
  for (var y = 0; y < height; y++) {
    for (var x = 0; x < width; x++) {
      final block = ((x ~/ 8) * 31 + (y ~/ 8) * 17 + seed * 101) % 7;
      final value = (block * 36 + x * 2) % 256;
      final at = (y * width + x) * 4;
      rgba
        ..[at] = value
        ..[at + 1] = value
        ..[at + 2] = value
        ..[at + 3] = 255;
    }
  }
  return PreviewPixels(width: width, height: height, rgba: rgba);
}

List<int> _bytes(int seed) => List.generate(12, (i) => (seed * 7 + i) % 256);

void main() {
  late Directory directory;
  late Future<CleanEngine> engine;
  late BridgeEasyWinsRepository repository;
  late MemoryMediaReader reader;

  setUpAll(() async {
    await RustLib.init(externalLibrary: ExternalLibrary.open(_libraryPath()));
  });

  setUp(() async {
    directory = Directory.systemTemp.createTempSync('brick_clean_easy_wins');
    engine = CleanEngine.open(
      databasePath: '${directory.path}/clean.db',
      key: List.filled(32, 9),
    );
    final gateway = MemoryPhotoLibraryGateway(
      access: LibraryAccess.full,
      items: [for (var i = 0; i < 4; i++) photoItem(i).copyWith(byteSize: 12)],
    );
    _ok(
      await LibrarySyncer(
        gateway,
        BridgeLibraryRepository(() => engine),
      ).sync(LibraryAccess.full),
    );
    repository = BridgeEasyWinsRepository(() => engine);
    reader = MemoryMediaReader(
      files: {
        'photo-0': [_bytes(1)],
        'photo-1': [_bytes(2)],
        'photo-2': [_bytes(1)],
        'photo-3': [_bytes(3)],
      },
    );
  });

  tearDown(() => directory.deleteSync(recursive: true));

  test('the list is refused until a scan has run', () async {
    expect(
      await repository.groups(SuggestionKind.identical),
      isA<Err<Object, EasyWinsFailure>>().having(
        (e) => e.failure,
        'failure',
        isA<ScanNotRun>(),
      ),
    );
  });

  test('a scan through the engine groups only the equal files', () async {
    _ok(
      await SuggestionScanner(
        repository,
        reader,
      ).run({SuggestionKind.identical}, (_) {}),
    );
    final list = _ok(await repository.groups(SuggestionKind.identical));
    expect(list.groups, hasLength(1));
    expect(list.groups.single.members.map((m) => m.item.platformId).toSet(), {
      'photo-0',
      'photo-2',
    });
    expect(list.groups.single.members.map((m) => m.suggested), [
      Decision.keep,
      Decision.remove,
    ]);
  });

  test('resolving a group puts the removed copy in a tray', () async {
    _ok(
      await SuggestionScanner(
        repository,
        reader,
      ).run({SuggestionKind.identical}, (_) {}),
    );
    final group = _ok(await repository.groups(SuggestionKind.identical))
        .groups
        .single;
    final keeper = group.members.first.item.assetId;
    final resolution = _ok(await repository.resolve(group.groupId, {keeper}));
    final tray = _ok(
      await BridgeReviewRepository(() => engine)
          .trayItems(resolution.sessionId),
    );
    expect(tray.map((i) => i.platformId), ['photo-2']);
    expect(
      _ok(await repository.groups(SuggestionKind.identical)).groups,
      isEmpty,
    );
  });

  test(
    'a stopped scan reports cancelled and the next scan completes it',
    () async {
      final scanner = SuggestionScanner(repository, reader, batchSize: 1);
      var stopped = false;
      final first = await scanner.run({SuggestionKind.identical}, (progress) {
        if (!stopped && progress.finished == 1) {
          stopped = true;
          unawaited(scanner.cancel());
        }
      });
      expect(
        first,
        isA<Err<Object, EasyWinsFailure>>().having(
          (e) => e.failure,
          'failure',
          isA<ScanCancelled>(),
        ),
      );
      final readsBefore = reader.reads.length;
      _ok(await scanner.run({SuggestionKind.identical}, (_) {}));
      expect(reader.reads.length - readsBefore, lessThan(6));
      expect(
        _ok(await repository.groups(SuggestionKind.identical)).groups,
        hasLength(1),
      );
    },
  );

  test('a preview scan through the engine groups look-alike photos', () async {
    reader.previews.addAll({
      'photo-0': _pattern(1),
      'photo-1': _pattern(1),
      'photo-2': _pattern(2),
      'photo-3': _pattern(3),
    });
    _ok(
      await SuggestionScanner(
        repository,
        reader,
      ).run({SuggestionKind.lookAlike}, (_) {}),
    );
    final list = _ok(await repository.groups(SuggestionKind.lookAlike));
    expect(list.groups, hasLength(1));
    final group = list.groups.single;
    expect(group.members.map((m) => m.item.platformId).toSet(), {
      'photo-0',
      'photo-1',
    });
    final best = group.members.singleWhere(
      (m) => m.item.assetId == group.bestShot,
    );
    expect(best.suggested, Decision.keep);
  });
}
