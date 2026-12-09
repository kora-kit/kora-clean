import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/library_access/domain/library_item.dart';
import 'package:brick_clean/features/review/domain/removal_batch.dart';
import 'package:brick_clean/features/review/domain/review_failure.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/domain/review_repository.dart';
import 'package:brick_clean/features/review/domain/review_snapshot.dart';

class _Session {
  new(this.id, this.target);

  final String id;
  final ReviewTarget target;
  final List<(String, Decision, int)> history = [];
  List<String>? album;
  bool open = true;
  int cutoff = 0;
}

class _Batch {
  new(this.id, this.session, this.items);

  final String id;
  final _Session session;
  final List<ReviewItem> items;
  bool settled = false;
}

class MemoryReviewRepository implements ReviewRepository {
  new({List<ReviewItem> items = const []}) : _items = [...items];

  final List<ReviewItem> _items;
  final Set<String> unavailable = {};
  final Set<String> protectedIds = {};
  final Set<String> framePlatformIds = {};
  final List<MonthCount> monthCounts = [];
  final Map<String, _Session> _sessions = {};
  final Map<String, _Batch> _batches = {};
  ReviewFailure? failure;
  int _ids = 0;

  @override
  ReviewResult<ReviewSnapshot> start(
    ReviewTarget target, {
    List<String> albumMembers = const [],
  }) async {
    final failure = this.failure;
    if (failure != null) return Err(failure);
    final album = target.queue is AlbumQueue ? albumMembers : null;
    final existing = _sessions.values.where(
      (s) => s.open && s.target == target,
    );
    if (existing.isNotEmpty) {
      return Ok(_snapshot(existing.first..album = album));
    }
    final session = _Session('session-${_ids++}', target)..album = album;
    if (_queue(session).isEmpty) return const Err(ReviewEmptyQueue());
    _sessions[session.id] = session;
    return Ok(_snapshot(session));
  }

  @override
  ReviewResult<ReviewSnapshot> resume(String sessionId) async {
    final session = _open(sessionId);
    if (session == null) return const Err(ReviewSessionGone());
    return Ok(_snapshot(session));
  }

  @override
  ReviewResult<ReviewSnapshot> refreshAlbum(
    String sessionId,
    List<String>? members,
  ) async {
    final session = _open(sessionId);
    if (session == null) return const Err(ReviewSessionGone());
    if (members == null) {
      session.open = false;
      return const Err(ReviewAlbumGone());
    }
    session.album = members;
    return Ok(_snapshot(session));
  }

  @override
  ReviewResult<BulkResult> recordMany(
    String sessionId,
    List<String> assetIds,
    Decision decision,
  ) async {
    final session = _open(sessionId);
    if (session == null) return const Err(ReviewSessionGone());
    if (assetIds.length > 1000) return const Err(ReviewTooManyItems());
    final locked = assetIds.where(_locked).length;
    if (locked > 0) return Err(ReviewItemsLocked(locked));
    final action = _ids++;
    final kept = assetIds.where((id) => !unavailable.contains(id)).toList();
    for (final id in kept) {
      session.history.add((id, decision, action));
    }
    return Ok(
      BulkResult(
        snapshot: _snapshot(session),
        droppedUnavailable: assetIds.length - kept.length,
      ),
    );
  }

  @override
  ReviewResult<List<ReviewItem>> queueItems(String sessionId) async {
    final session = _open(sessionId);
    if (session == null) return const Err(ReviewSessionGone());
    return Ok(_queue(session));
  }

  @override
  ReviewResult<List<MonthCount>> months(
    MediaFilter filter, {
    required int offsetMinutes,
  }) async => Ok([...monthCounts]);

  @override
  ReviewResult<ProtectResult> setProtected(
    List<String> assetIds, {
    required bool protected,
  }) async {
    var changed = 0;
    var leftTray = 0;
    for (final id in assetIds) {
      if (protected) {
        if (protectedIds.add(id)) changed++;
        for (final session in _sessions.values) {
          if (_current(session)[id] == Decision.remove) {
            session.history.removeWhere((entry) => entry.$1 == id);
            leftTray++;
          }
        }
      } else if (protectedIds.remove(id)) {
        changed++;
      }
    }
    return Ok(ProtectResult(changed: changed, leftTray: leftTray));
  }

  _Session? _open(String sessionId) {
    final session = _sessions[sessionId];
    return session != null && session.open ? session : null;
  }

  @override
  ReviewResult<ReviewSnapshot> record(
    String sessionId,
    String assetId,
    Decision decision,
  ) async {
    final session = _sessions[sessionId];
    if (session == null) return const Err(ReviewSessionGone());
    if (unavailable.contains(assetId)) {
      return const Err(ReviewItemUnavailable());
    }
    if (_locked(assetId)) return const Err(ReviewItemLocked());
    session.history.add((assetId, decision, _ids++));
    return Ok(_snapshot(session));
  }

  @override
  ReviewResult<UndoResult> undo(String sessionId) async {
    final session = _sessions[sessionId];
    if (session == null) return const Err(ReviewSessionGone());
    if (session.history.length <= session.cutoff) {
      return const Err(ReviewNothingToUndo());
    }
    final (assetId, _, action) = session.history.last;
    final before = session.history.length;
    session.history.removeWhere((entry) => entry.$3 == action);
    return Ok(
      UndoResult(
        item: _items.firstWhere((item) => item.assetId == assetId),
        restored: _current(session)[assetId] ?? Decision.undecided,
        snapshot: _snapshot(session),
        reversed: before - session.history.length,
      ),
    );
  }

  @override
  ReviewResult<List<ReviewItem>> trayItems(String sessionId) async {
    final session = _sessions[sessionId];
    if (session == null) return const Err(ReviewSessionGone());
    return Ok(_tray(session));
  }

  @override
  ReviewResult<List<String>> trayFrames(String sessionId) async {
    final session = _sessions[sessionId];
    if (session == null) return const Err(ReviewSessionGone());
    return Ok([
      for (final item in _tray(session))
        if (framePlatformIds.contains(item.platformId)) item.platformId,
    ]);
  }

  @override
  ReviewResult<int> markFramesGone(List<String> platformIds) async {
    final gone = _items.where(
      (item) =>
          framePlatformIds.contains(item.platformId) &&
          platformIds.contains(item.platformId) &&
          unavailable.add(item.assetId),
    );
    return Ok(gone.length);
  }

  @override
  ReviewResult<PreparedBatch> prepare(
    String sessionId, {
    int? perRequestLimit,
    int? batchSize,
  }) async {
    final session = _sessions[sessionId];
    if (session == null) return const Err(ReviewSessionGone());
    if (_batches.values.any((b) => b.session == session && !b.settled)) {
      return const Err(ReviewBatchPending());
    }
    final tray = _tray(session);
    if (tray.isEmpty) return const Err(ReviewEmptyTray());
    final items = tray.take(batchSize ?? tray.length).toList();
    final left = tray.skip(items.length).toList();
    final batch = _Batch('batch-${_ids++}', session, items);
    _batches[batch.id] = batch;
    final limit = perRequestLimit ?? items.length;
    return Ok(
      PreparedBatch(
        batchId: batch.id,
        platformIds: [for (final item in items) item.platformId],
        knownBytes: _known(items),
        unknownSizeCount: items.where((i) => i.byteSize == null).length,
        requests: (items.length + limit - 1) ~/ limit,
        leftCount: left.length,
        leftKnownBytes: _known(left),
      ),
    );
  }

  @override
  ReviewResult<BatchResult> settle(
    String batchId, {
    required List<String> gone,
    required bool failed,
  }) async {
    final batch = _batches[batchId];
    if (batch == null) {
      return const Err(ReviewUnexpected('clean.batch.unknown'));
    }
    if (batch.settled) {
      return const Err(ReviewUnexpected('clean.batch.already_settled'));
    }
    batch.settled = true;
    final removed = batch.items
        .where((item) => gone.contains(item.platformId))
        .toList();
    unavailable.addAll(removed.map((item) => item.assetId));
    if (removed.isNotEmpty) batch.session.cutoff = batch.session.history.length;
    return Ok(
      BatchResult(
        outcome: removed.isEmpty
            ? (failed ? BatchOutcome.failed : BatchOutcome.cancelled)
            : removed.length == batch.items.length
            ? BatchOutcome.allRemoved
            : BatchOutcome.someRemoved,
        removed: removed.length,
        stillPresent: batch.items.length - removed.length,
        droppedUnavailable: 0,
        freedBytes: _known(removed),
        removedUnknownSize: removed.where((i) => i.byteSize == null).length,
      ),
    );
  }

  @override
  ReviewResult<List<PendingBatch>> pending() async => Ok([
    for (final batch in _batches.values.where((b) => !b.settled))
      PendingBatch(
        batchId: batch.id,
        platformIds: [for (final item in batch.items) item.platformId],
      ),
  ]);

  bool _locked(String assetId) => _batches.values.any(
    (b) => !b.settled && b.items.any((item) => item.assetId == assetId),
  );

  Map<String, Decision> _current(_Session session) => {
    for (final (asset, decision, _) in session.history) asset: decision,
  };

  List<ReviewItem> _queue(_Session session) {
    final current = _current(session);
    final filter = session.target.filter;
    final album = session.album;
    final queue = _items.where((item) {
      final decided = current[item.assetId] ?? Decision.undecided;
      return !unavailable.contains(item.assetId) &&
          !protectedIds.contains(item.assetId) &&
          (album == null || album.contains(item.platformId)) &&
          decided == Decision.undecided &&
          !_locked(item.assetId) &&
          (filter == MediaFilter.all ||
              (filter == MediaFilter.photos) == (item.kind == MediaKind.photo));
    }).toList()..sort((a, b) => b.capturedAt.compareTo(a.capturedAt));
    return queue;
  }

  List<ReviewItem> _tray(_Session session) {
    final current = _current(session);
    return _items
        .where(
          (item) =>
              current[item.assetId] == Decision.remove &&
              !unavailable.contains(item.assetId),
        )
        .toList();
  }

  static int _known(List<ReviewItem> items) =>
      items.fold(0, (sum, item) => sum + (item.byteSize ?? 0));

  ReviewSnapshot _snapshot(_Session session) {
    final queue = _queue(session);
    final tray = _tray(session);
    final current = _current(session);
    final pending = _batches.values.where((b) => b.session == session);
    return ReviewSnapshot(
      sessionId: session.id,
      target: session.target,
      position: current.values.where((d) => d != Decision.undecided).length,
      next: queue.take(3).toList(),
      remaining: queue.length,
      tray: TraySummary(
        count: tray.length,
        knownBytes: _known(tray),
        unknownSizeCount: tray.where((item) => item.byteSize == null).length,
      ),
      canUndo: session.history.length > session.cutoff,
      pendingBatchId: pending.where((b) => !b.settled).firstOrNull?.id,
    );
  }
}
