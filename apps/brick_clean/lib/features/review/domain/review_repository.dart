import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/review/domain/removal_batch.dart';
import 'package:brick_clean/features/review/domain/review_failure.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/domain/review_snapshot.dart';

typedef ReviewResult<T> = Future<Result<T, ReviewFailure>>;

abstract interface class ReviewRepository {
  ReviewResult<ReviewSnapshot> start(
    ReviewTarget target, {
    List<String> albumMembers = const [],
  });

  ReviewResult<ReviewSnapshot> resume(String sessionId);

  ReviewResult<ReviewSnapshot> refreshAlbum(
    String sessionId,
    List<String>? members,
  );

  ReviewResult<BulkResult> recordMany(
    String sessionId,
    List<String> assetIds,
    Decision decision,
  );

  ReviewResult<List<ReviewItem>> queueItems(String sessionId);

  ReviewResult<List<MonthCount>> months(
    MediaFilter filter, {
    required int offsetMinutes,
  });

  ReviewResult<ProtectResult> setProtected(
    List<String> assetIds, {
    required bool protected,
  });

  ReviewResult<ReviewSnapshot> record(
    String sessionId,
    String assetId,
    Decision decision,
  );

  ReviewResult<UndoResult> undo(String sessionId);

  ReviewResult<List<ReviewItem>> trayItems(String sessionId);

  ReviewResult<PreparedBatch> prepare(
    String sessionId, {
    int? perRequestLimit,
    int? batchSize,
  });

  ReviewResult<BatchResult> settle(
    String batchId, {
    required List<String> gone,
    required bool failed,
  });

  ReviewResult<List<PendingBatch>> pending();

  ReviewResult<List<String>> trayFrames(String sessionId);

  ReviewResult<int> markFramesGone(List<String> platformIds);
}
