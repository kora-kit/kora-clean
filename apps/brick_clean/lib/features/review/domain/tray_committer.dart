import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/library_access/domain/library_access.dart';
import 'package:brick_clean/features/review/domain/media_remover.dart';
import 'package:brick_clean/features/review/domain/removal_batch.dart';
import 'package:brick_clean/features/review/domain/review_failure.dart';
import 'package:brick_clean/features/review/domain/review_repository.dart';

class TrayCommitter {
  const new(this._repository, this._remover, {this.onSettled});

  final ReviewRepository _repository;
  final MediaRemover _remover;
  final Future<void> Function()? onSettled;

  int requestsFor(int count) {
    final limit = _remover.perRequestLimit;
    if (limit == null || count == 0) return 1;
    return (count + limit - 1) ~/ limit;
  }

  Future<Result<BatchResult, ReviewFailure>> commit(
    String sessionId, {
    int? batchSize,
  }) async {
    final checked = await _dropMissingFrames(sessionId);
    if (checked case Err(:final failure)) return Err(failure);
    final prepared = await _repository.prepare(
      sessionId,
      perRequestLimit: _remover.perRequestLimit,
      batchSize: batchSize,
    );
    switch (prepared) {
      case Err(:final failure):
        return Err(failure);
      case Ok(value: final batch):
        var failed = false;
        for (final chunk in _chunks(batch.platformIds)) {
          if (!await _remover.requestRemoval(chunk)) failed = true;
        }
        return await _settle(batch.batchId, batch.platformIds, failed: failed);
    }
  }

  Future<Result<int, ReviewFailure>> _dropMissingFrames(
    String sessionId,
  ) async {
    final frames = await _repository.trayFrames(sessionId);
    switch (frames) {
      case Err(:final failure):
        return Err(failure);
      case Ok(value: final ids):
        if (ids.isEmpty) return const Ok(0);
        final gone = await _remover.goneOf(ids);
        if (gone.isEmpty) return const Ok(0);
        return await _repository.markFramesGone(
          ids.where(gone.contains).toList(growable: false),
        );
    }
  }

  Future<Result<int, ReviewFailure>> recover(LibraryAccess access) async {
    final pending = await _repository.pending();
    switch (pending) {
      case Err(:final failure):
        return Err(failure);
      case Ok(value: final batches):
        if (!access.seesLibrary) return Ok(batches.length);
        for (final batch in batches) {
          final settled = await _settle(
            batch.batchId,
            batch.platformIds,
            failed: false,
          );
          if (settled case Err(:final failure)) return Err(failure);
        }
        return const Ok(0);
    }
  }

  Future<Result<BatchResult, ReviewFailure>> _settle(
    String batchId,
    List<String> platformIds, {
    required bool failed,
  }) async {
    final gone = await _remover.goneOf(platformIds);
    final settled = await _repository.settle(
      batchId,
      gone: platformIds.where(gone.contains).toList(growable: false),
      failed: failed,
    );
    if (settled is Ok) await onSettled?.call();
    return settled;
  }

  Iterable<List<String>> _chunks(List<String> ids) sync* {
    final size = _remover.perRequestLimit ?? ids.length;
    for (var start = 0; start < ids.length; start += size) {
      final end = start + size < ids.length ? start + size : ids.length;
      yield ids.sublist(start, end);
    }
  }
}
