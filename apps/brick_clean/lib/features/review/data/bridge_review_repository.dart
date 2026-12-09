import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/library_access/domain/library_item.dart';
import 'package:brick_clean/features/review/domain/removal_batch.dart';
import 'package:brick_clean/features/review/domain/review_failure.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/domain/review_repository.dart';
import 'package:brick_clean/features/review/domain/review_snapshot.dart';
import 'package:brick_clean/src/rust/api/engine.dart' as rust;
import 'package:brick_clean/src/rust/api/library.dart' as rust;
import 'package:brick_clean/src/rust/api/review.dart' as rust;

class BridgeReviewRepository implements ReviewRepository {
  const new(this._engine);

  final Future<rust.CleanEngine> Function() _engine;

  @override
  ReviewResult<ReviewSnapshot> start(
    ReviewTarget target, {
    List<String> albumMembers = const [],
  }) => _guard(
    () async => _snapshot(
      await (await _engine()).startSession(
        queue: _queue(target.queue),
        filter: _filter(target.filter),
        albumMembers: albumMembers,
      ),
    ),
  );

  @override
  ReviewResult<ReviewSnapshot> resume(String sessionId) => _guard(
    () async => _snapshot(
      await (await _engine()).resumeSession(
        sessionId: sessionId,
        album: const rust.CleanAlbumUpdate.unchanged(),
      ),
    ),
  );

  @override
  ReviewResult<ReviewSnapshot> refreshAlbum(
    String sessionId,
    List<String>? members,
  ) => _guard(
    () async => _snapshot(
      await (await _engine()).resumeSession(
        sessionId: sessionId,
        album: members == null
            ? const rust.CleanAlbumUpdate.gone()
            : rust.CleanAlbumUpdate.members(members),
      ),
    ),
  );

  @override
  ReviewResult<BulkResult> recordMany(
    String sessionId,
    List<String> assetIds,
    Decision decision,
  ) => _guard(() async {
    final outcome = await (await _engine()).recordDecisions(
      sessionId: sessionId,
      assetIds: assetIds,
      decision: _decision(decision),
    );
    return BulkResult(
      snapshot: _snapshot(outcome.snapshot),
      droppedUnavailable: outcome.droppedUnavailable,
    );
  });

  @override
  ReviewResult<List<ReviewItem>> queueItems(String sessionId) => _guard(
    () async =>
        (await (await _engine()).queueItems(sessionId: sessionId))
            .map(itemOf)
            .toList(growable: false),
  );

  @override
  ReviewResult<List<MonthCount>> months(
    MediaFilter filter, {
    required int offsetMinutes,
  }) => _guard(
    () async =>
        (await (await _engine()).listMonths(
              filter: _filter(filter),
              offsetMinutes: offsetMinutes,
            ))
            .map(
              (month) => MonthCount(
                year: month.year,
                month: month.month,
                left: month.left,
              ),
            )
            .toList(growable: false),
  );

  @override
  ReviewResult<ProtectResult> setProtected(
    List<String> assetIds, {
    required bool protected,
  }) => _guard(() async {
    final outcome = await (await _engine()).setProtected(
      assetIds: assetIds,
      protected: protected,
    );
    return ProtectResult(changed: outcome.changed, leftTray: outcome.leftTray);
  });

  @override
  ReviewResult<ReviewSnapshot> record(
    String sessionId,
    String assetId,
    Decision decision,
  ) => _guard(
    () async => _snapshot(
      await (await _engine()).recordDecision(
        sessionId: sessionId,
        assetId: assetId,
        decision: _decision(decision),
      ),
    ),
  );

  static rust.CleanDecision _decision(Decision decision) => switch (decision) {
    Decision.keep => rust.CleanDecision.keep,
    Decision.remove => rust.CleanDecision.remove,
    Decision.skip => rust.CleanDecision.skip,
    Decision.undecided => rust.CleanDecision.undecided,
  };

  @override
  ReviewResult<UndoResult> undo(String sessionId) => _guard(() async {
    final outcome = await (await _engine()).undoDecision(sessionId: sessionId);
    return UndoResult(
      item: itemOf(outcome.item),
      restored: switch (outcome.restored) {
        rust.CleanDecision.keep => Decision.keep,
        rust.CleanDecision.remove => Decision.remove,
        rust.CleanDecision.skip => Decision.skip,
        rust.CleanDecision.undecided => Decision.undecided,
      },
      snapshot: _snapshot(outcome.snapshot),
      reversed: outcome.reversed,
    );
  });

  @override
  ReviewResult<List<ReviewItem>> trayItems(String sessionId) => _guard(
    () async =>
        (await (await _engine()).trayItems(sessionId: sessionId))
            .map(itemOf)
            .toList(growable: false),
  );

  @override
  ReviewResult<List<String>> trayFrames(String sessionId) => _guard(
    () async => await (await _engine()).trayFrames(sessionId: sessionId),
  );

  @override
  ReviewResult<int> markFramesGone(List<String> platformIds) => _guard(
    () async =>
        await (await _engine()).markFramesGone(platformIds: platformIds),
  );

  @override
  ReviewResult<PreparedBatch> prepare(
    String sessionId, {
    int? perRequestLimit,
    int? batchSize,
  }) => _guard(() async {
    final batch = await (await _engine()).prepareBatch(
      sessionId: sessionId,
      perRequestLimit: perRequestLimit,
      batchSize: batchSize,
    );
    return PreparedBatch(
      batchId: batch.batchId,
      platformIds: batch.platformIds,
      knownBytes: batch.knownBytes,
      unknownSizeCount: batch.unknownSizeCount,
      requests: batch.requests,
      leftCount: batch.leftCount,
      leftKnownBytes: batch.leftKnownBytes,
    );
  });

  @override
  ReviewResult<BatchResult> settle(
    String batchId, {
    required List<String> gone,
    required bool failed,
  }) => _guard(() async {
    final result = await (await _engine()).settleBatch(
      batchId: batchId,
      gonePlatformIds: gone,
      failed: failed,
    );
    return BatchResult(
      outcome: switch (result.outcome) {
        rust.CleanBatchOutcome.allRemoved => BatchOutcome.allRemoved,
        rust.CleanBatchOutcome.someRemoved => BatchOutcome.someRemoved,
        rust.CleanBatchOutcome.cancelled => BatchOutcome.cancelled,
        rust.CleanBatchOutcome.failed => BatchOutcome.failed,
      },
      removed: result.removed,
      stillPresent: result.stillPresent,
      droppedUnavailable: result.droppedUnavailable,
      freedBytes: result.freedBytes,
      removedUnknownSize: result.removedUnknownSize,
    );
  });

  @override
  ReviewResult<List<PendingBatch>> pending() => _guard(
    () async => (await (await _engine()).pendingBatches())
        .map(
          (batch) => PendingBatch(
            batchId: batch.batchId,
            platformIds: batch.platformIds,
          ),
        )
        .toList(growable: false),
  );

  Future<Result<T, ReviewFailure>> _guard<T>(Future<T> Function() call) async {
    try {
      return Ok(await call());
    } on rust.CleanFailure catch (failure) {
      return Err(_toFailure(failure.code, failure.count ?? 0));
    }
  }

  static rust.CleanQueue _queue(ReviewQueue queue) => switch (queue) {
    NewestQueue() => const rust.CleanQueue.newest(),
    OldestQueue() => const rust.CleanQueue.oldest(),
    LargestQueue() => const rust.CleanQueue.largest(),
    MonthQueue(:final year, :final month) => rust.CleanQueue.month(
      startMs: DateTime(year, month).millisecondsSinceEpoch,
      endMs: DateTime(year, month + 1).millisecondsSinceEpoch,
    ),
    ScreenCaptureQueue() => const rust.CleanQueue.screenCaptures(),
    LargeVideoQueue() => const rust.CleanQueue.largeVideos(),
    IdenticalQueue() => const rust.CleanQueue.identical(),
    ThisDayQueue(:final year, :final month, :final day, :final offsetMinutes) =>
      rust.CleanQueue.thisDay(
        month: month,
        day: day,
        year: year,
        offsetMinutes: offsetMinutes,
      ),
    AlbumQueue(:final albumId) => rust.CleanQueue.album(albumId: albumId),
    SetAsideQueue() => const rust.CleanQueue.setAside(),
    LookAlikeQueue() => const rust.CleanQueue.lookAlike(),
    ScreenLookAlikeQueue() => const rust.CleanQueue.screenLookAlike(),
    VideoLookAlikeQueue() => const rust.CleanQueue.videoLookAlike(),
    SoftShotQueue() => const rust.CleanQueue.softShots(),
  };

  static ReviewQueue _fromQueue(rust.CleanQueue queue) => switch (queue) {
    rust.CleanQueue_Newest() => const ReviewQueue.newest(),
    rust.CleanQueue_Oldest() => const ReviewQueue.oldest(),
    rust.CleanQueue_Largest() => const ReviewQueue.largest(),
    rust.CleanQueue_Month(:final startMs) => _month(
      DateTime.fromMillisecondsSinceEpoch(startMs),
    ),
    rust.CleanQueue_ScreenCaptures() => const ReviewQueue.screenCaptures(),
    rust.CleanQueue_LargeVideos() => const ReviewQueue.largeVideos(),
    rust.CleanQueue_Identical() => const ReviewQueue.identical(),
    rust.CleanQueue_ThisDay(
      :final year,
      :final month,
      :final day,
      :final offsetMinutes,
    ) =>
      ReviewQueue.thisDay(
        year: year,
        month: month,
        day: day,
        offsetMinutes: offsetMinutes,
      ),
    rust.CleanQueue_Album(:final albumId) => ReviewQueue.album(
      albumId: albumId,
    ),
    rust.CleanQueue_SetAside() => const ReviewQueue.setAside(),
    rust.CleanQueue_LookAlike() => const ReviewQueue.lookAlike(),
    rust.CleanQueue_ScreenLookAlike() => const ReviewQueue.screenLookAlike(),
    rust.CleanQueue_VideoLookAlike() => const ReviewQueue.videoLookAlike(),
    rust.CleanQueue_SoftShots() => const ReviewQueue.softShots(),
  };

  static ReviewQueue _month(DateTime start) =>
      ReviewQueue.month(year: start.year, month: start.month);

  static rust.CleanMediaFilter _filter(MediaFilter filter) => switch (filter) {
    MediaFilter.all => rust.CleanMediaFilter.all,
    MediaFilter.photos => rust.CleanMediaFilter.photos,
    MediaFilter.videos => rust.CleanMediaFilter.videos,
  };

  static MediaFilter _fromFilter(rust.CleanMediaFilter filter) =>
      switch (filter) {
        rust.CleanMediaFilter.all => MediaFilter.all,
        rust.CleanMediaFilter.photos => MediaFilter.photos,
        rust.CleanMediaFilter.videos => MediaFilter.videos,
      };

  static ReviewSnapshot _snapshot(rust.CleanSessionSnapshot snapshot) =>
      ReviewSnapshot(
        sessionId: snapshot.sessionId,
        target: ReviewTarget(
          queue: _fromQueue(snapshot.queue),
          filter: _fromFilter(snapshot.filter),
        ),
        position: snapshot.position,
        next: snapshot.next.map(itemOf).toList(growable: false),
        remaining: snapshot.remaining,
        tray: TraySummary(
          count: snapshot.tray.count,
          knownBytes: snapshot.tray.knownBytes,
          unknownSizeCount: snapshot.tray.unknownSizeCount,
          unavailableCount: snapshot.tray.unavailableCount,
          coveredFrames: snapshot.tray.coveredFrames,
        ),
        canUndo: snapshot.canUndo,
        pendingBatchId: snapshot.pendingBatch,
      );

  static ReviewItem itemOf(rust.CleanQueueItem item) => ReviewItem(
    assetId: item.assetId,
    platformId: item.platformId,
    kind: switch (item.mediaKind) {
      rust.CleanMediaKind.photo => MediaKind.photo,
      rust.CleanMediaKind.video => MediaKind.video,
    },
    capturedAt: DateTime.fromMillisecondsSinceEpoch(
      item.capturedAtMs,
      isUtc: true,
    ),
    onDevice: item.onDevice,
    compound: switch (item.compoundKind) {
      rust.CleanCompoundKind.single => CompoundKind.single,
      rust.CleanCompoundKind.livePair => CompoundKind.livePair,
      rust.CleanCompoundKind.burst => CompoundKind.burst,
      rust.CleanCompoundKind.rawPair => CompoundKind.rawPair,
      rust.CleanCompoundKind.motionPhoto => CompoundKind.motionPhoto,
    },
    partCount: item.partCount,
    byteSize: item.byteSize,
    duration: item.durationSeconds == null
        ? null
        : Duration(
            microseconds:
                (item.durationSeconds! * Duration.microsecondsPerSecond)
                    .round(),
          ),
    favourite: item.favourite,
    protected: item.protected,
  );

  static ReviewFailure _toFailure(String code, int count) => switch (code) {
    'storage.wrong_key' || 'storage.invalid_key' => const ReviewLocked(),
    'storage.database_newer' => const ReviewNewerData(),
    'clean.session.empty_queue' => const ReviewEmptyQueue(),
    'clean.session.not_found' ||
    'clean.session.closed' => const ReviewSessionGone(),
    'clean.decision.item_locked' => const ReviewItemLocked(),
    'clean.decision.item_unavailable' ||
    'clean.decision.unknown_item' => const ReviewItemUnavailable(),
    'clean.decision.nothing_to_undo' => const ReviewNothingToUndo(),
    'clean.batch.empty_tray' => const ReviewEmptyTray(),
    'clean.batch.already_pending' ||
    'clean.session.batch_pending' => const ReviewBatchPending(),
    'clean.session.album_not_found' => const ReviewAlbumGone(),
    'clean.decision.too_many_items' => const ReviewTooManyItems(),
    'clean.decision.items_locked' => ReviewItemsLocked(count),
    'clean.decision.unknown_items' ||
    'clean.protect.unknown_items' => const ReviewItemUnavailable(),
    _ => ReviewUnexpected(code),
  };
}
