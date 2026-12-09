import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/review/domain/removal_batch.dart';
import 'package:brick_clean/features/review/domain/review_failure.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/domain/review_snapshot.dart';

typedef ReviewResult<T> = Future<Result<T, ReviewFailure>>;

abstract interface class ReviewRepository {
  ReviewResult<ReviewSnapshot> start(ReviewTarget target);

  ReviewResult<ReviewSnapshot> resume(String sessionId);

  ReviewResult<ReviewSnapshot> record(
    String sessionId,
    String assetId,
    Decision decision,
  );

  ReviewResult<UndoResult> undo(String sessionId);

  ReviewResult<List<ReviewItem>> trayItems(String sessionId);

  ReviewResult<PreparedBatch> prepare(String sessionId, {int? perRequestLimit});

  ReviewResult<BatchResult> settle(
    String batchId, {
    required List<String> gone,
    required bool failed,
  });

  ReviewResult<List<PendingBatch>> pending();
}
