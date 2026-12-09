import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/library_access/domain/library_access.dart';
import 'package:brick_clean/features/review/data/memory_media_remover.dart';
import 'package:brick_clean/features/review/data/memory_review_repository.dart';
import 'package:brick_clean/features/review/domain/removal_batch.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/domain/tray_committer.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/review_fixtures.dart';

const _target = ReviewTarget(
  queue: ReviewQueue.newest(),
  filter: MediaFilter.all,
);

T _ok<T>(Result<T, Object> result) => switch (result) {
  Ok(:final value) => value,
  Err(:final failure) => throw StateError('$failure'),
};

Future<(MemoryReviewRepository, MemoryMediaRemover, String)> _trayOf(
  int count, {
  int? limit,
}) async {
  final items = reviewLibrary(count + 2);
  final repository = MemoryReviewRepository(items: items);
  final remover = MemoryMediaRemover(
    library: items.map((item) => item.platformId),
    perRequestLimit: limit,
  );
  var snapshot = _ok(await repository.start(_target));
  for (var i = 0; i < count; i++) {
    final next = snapshot.next.first.assetId;
    snapshot = _ok(
      await repository.record(snapshot.sessionId, next, Decision.remove),
    );
  }
  return (repository, remover, snapshot.sessionId);
}

void main() {
  test('deciding changes nothing in the library; an accepted commit removes '
      'exactly the tray', () async {
    final (repository, remover, session) = await _trayOf(3);
    final before = {...remover.library};
    expect(remover.requests, isEmpty);
    final tray = _ok(await repository.trayItems(session));
    expect(remover.library, before);
    final result = _ok(
      await TrayCommitter(repository, remover).commit(session),
    );
    expect(result.outcome, BatchOutcome.allRemoved);
    expect(
      before.difference(remover.library),
      tray.map((item) => item.platformId).toSet(),
    );
  });

  test('a tray over the request limit is sent in consecutive requests and '
      'settled once', () async {
    final (repository, remover, session) = await _trayOf(5, limit: 2);
    final committer = TrayCommitter(repository, remover);
    expect(committer.requestsFor(5), 3);
    _ok(await committer.commit(session));
    expect(remover.requests.map((chunk) => chunk.length), [2, 2, 1]);
    expect(_ok(await repository.pending()), isEmpty);
  });

  test(
    'a dismissed confirmation is settled as cancelled and keeps the tray',
    () async {
      final (repository, remover, session) = await _trayOf(2);
      remover.accept = false;
      final before = _ok(await repository.trayItems(session));
      final result = _ok(
        await TrayCommitter(repository, remover).commit(session),
      );
      expect(result.outcome, BatchOutcome.cancelled);
      expect(_ok(await repository.trayItems(session)), before);
    },
  );

  test('a system error with nothing removed is settled as failed', () async {
    final (repository, remover, session) = await _trayOf(2);
    remover.fail = true;
    final result = _ok(
      await TrayCommitter(repository, remover).commit(session),
    );
    expect(result.outcome, BatchOutcome.failed);
  });

  test('an interrupted commit waits without access and settles from the '
      'library once access returns', () async {
    final (repository, remover, session) = await _trayOf(3);
    final batch = _ok(await repository.prepare(session));
    remover.library.remove(batch.platformIds.first);
    final committer = TrayCommitter(repository, remover);
    expect(_ok(await committer.recover(LibraryAccess.denied)), 1);
    expect(_ok(await repository.pending()), hasLength(1));
    expect(_ok(await committer.recover(LibraryAccess.full)), 0);
    expect(_ok(await repository.pending()), isEmpty);
    expect(_ok(await repository.trayItems(session)), hasLength(2));
  });

  test('a burst frame the library no longer holds is left out of the batch '
      'and never requested', () async {
    final (repository, remover, session) = await _trayOf(3);
    final tray = _ok(await repository.trayItems(session));
    final missing = tray.first.platformId;
    repository.framePlatformIds.addAll(tray.take(2).map((i) => i.platformId));
    remover.library.remove(missing);
    final result = _ok(
      await TrayCommitter(repository, remover).commit(session),
    );
    expect(result.outcome, BatchOutcome.allRemoved);
    final requested = remover.requests.expand((ids) => ids).toSet();
    expect(requested, tray.skip(1).map((i) => i.platformId).toSet());
  });
}
