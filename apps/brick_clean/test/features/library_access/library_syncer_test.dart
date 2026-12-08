import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/library_access/data/memory_library_repository.dart';
import 'package:brick_clean/features/library_access/data/memory_photo_library_gateway.dart';
import 'package:brick_clean/features/library_access/domain/library_access.dart';
import 'package:brick_clean/features/library_access/domain/library_failure.dart';
import 'package:brick_clean/features/library_access/domain/library_status.dart';
import 'package:brick_clean/features/library_access/domain/library_syncer.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/library_fixtures.dart';

LibraryStatus _status(Result<LibraryStatus, LibraryFailure> result) =>
    (result as Ok<LibraryStatus, LibraryFailure>).value;

void main() {
  for (final photos in [0, 1, 4, 5, 9]) {
    test(
      '$photos photos in pages of 4 all arrive in one complete sync',
      () async {
        final gateway = MemoryPhotoLibraryGateway(
          access: LibraryAccess.full,
          items: mixedLibrary(photos: photos, videos: 0),
        );
        final syncer = LibrarySyncer(
          gateway,
          MemoryLibraryRepository(),
          pageSize: 4,
        );
        final status = _status(await syncer.sync(LibraryAccess.full));
        expect(status.availablePhotos, photos);
        expect(status.syncComplete, isTrue);
      },
    );
  }

  test('losing access makes every item unavailable', () async {
    final gateway = MemoryPhotoLibraryGateway(
      access: LibraryAccess.full,
      items: mixedLibrary(),
    );
    final syncer = LibrarySyncer(gateway, MemoryLibraryRepository());
    await syncer.sync(LibraryAccess.full);
    gateway.access = LibraryAccess.denied;
    final status = _status(await syncer.sync(LibraryAccess.denied));
    expect(status.availablePhotos + status.availableVideos, 0);
  });

  test(
    'syncs started together run one after another without conflict',
    () async {
      final gateway = MemoryPhotoLibraryGateway(
        access: LibraryAccess.full,
        items: mixedLibrary(photos: 10, videos: 0),
      );
      final syncer = LibrarySyncer(
        gateway,
        MemoryLibraryRepository(),
        pageSize: 3,
      );
      final results = await Future.wait([
        syncer.sync(LibraryAccess.full),
        syncer.sync(LibraryAccess.full),
      ]);
      expect(results.map((r) => _status(r).availablePhotos), [10, 10]);
    },
  );

  test(
    'before access is asked for, nothing is read from the library',
    () async {
      final gateway = MemoryPhotoLibraryGateway(items: mixedLibrary());
      final status = _status(
        await LibrarySyncer(
          gateway,
          MemoryLibraryRepository(),
        ).sync(LibraryAccess.notAsked),
      );
      expect(status.generation, 0);
    },
  );
}
