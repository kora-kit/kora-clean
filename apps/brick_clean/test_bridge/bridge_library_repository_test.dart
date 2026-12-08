import 'dart:io';

import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/library_access/data/bridge_library_repository.dart';
import 'package:brick_clean/features/library_access/data/memory_photo_library_gateway.dart';
import 'package:brick_clean/features/library_access/domain/library_access.dart';
import 'package:brick_clean/features/library_access/domain/library_failure.dart';
import 'package:brick_clean/features/library_access/domain/library_status.dart';
import 'package:brick_clean/features/library_access/domain/library_syncer.dart';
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

LibraryStatus _status(Result<LibraryStatus, LibraryFailure> result) =>
    (result as Ok<LibraryStatus, LibraryFailure>).value;

void main() {
  late Directory directory;

  setUpAll(() async {
    await RustLib.init(externalLibrary: ExternalLibrary.open(_libraryPath()));
  });

  setUp(() => directory = Directory.systemTemp.createTempSync('brick_clean'));

  tearDown(() => directory.deleteSync(recursive: true));

  BridgeLibraryRepository repository(int keyByte) => BridgeLibraryRepository(
    () => CleanEngine.open(
      databasePath: '${directory.path}/clean.db',
      key: List.filled(32, keyByte),
    ),
  );

  test('a paged library sync through the engine survives reopening', () async {
    final gateway = MemoryPhotoLibraryGateway(
      access: LibraryAccess.full,
      items: mixedLibrary(photos: 1200, videos: 30),
    );
    await LibrarySyncer(gateway, repository(1)).sync(LibraryAccess.full);
    final reopened = _status(await repository(1).status());
    expect(reopened.availablePhotos, 1200);
    expect(reopened.availableVideos, 30);
    expect(reopened.syncComplete, isTrue);
  });

  test(
    'items gone from the library or behind denied access become unavailable',
    () async {
      final gateway = MemoryPhotoLibraryGateway(
        access: LibraryAccess.full,
        items: mixedLibrary(photos: 4),
      );
      final syncer = LibrarySyncer(gateway, repository(1));
      await syncer.sync(LibraryAccess.full);
      gateway.items = mixedLibrary(photos: 2);
      expect(_status(await syncer.sync(LibraryAccess.full)).availablePhotos, 2);
      gateway.access = LibraryAccess.denied;
      final denied = _status(await syncer.sync(LibraryAccess.denied));
      expect(denied.availablePhotos + denied.availableVideos, 0);
    },
  );

  test('engine failures arrive as typed failures, never exceptions', () async {
    await repository(1).status();
    final wrongKey = await repository(2).status();
    expect(
      (wrongKey as Err<LibraryStatus, LibraryFailure>).failure,
      isA<LibraryLocked>(),
    );
    Future<Result<Object, LibraryFailure>> finish() => repository(1).syncPage(
      generation: 1,
      access: LibraryAccess.full,
      items: const [],
      last: true,
    );
    await finish();
    final stale = await finish();
    expect(
      (stale as Err<Object, LibraryFailure>).failure,
      isA<LibraryStaleGeneration>(),
    );
  });
}
