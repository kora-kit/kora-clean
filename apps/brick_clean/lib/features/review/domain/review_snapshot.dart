import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'review_snapshot.freezed.dart';

@freezed
abstract class TraySummary with _$TraySummary {
  const factory({
    @Default(0) int count,
    @Default(0) int knownBytes,
    @Default(0) int unknownSizeCount,
    @Default(0) int unavailableCount,
  }) = _TraySummary;
}

@freezed
abstract class ReviewSnapshot with _$ReviewSnapshot {
  const factory({
    required String sessionId,
    required ReviewTarget target,
    required int position,
    required List<ReviewItem> next,
    required int remaining,
    required TraySummary tray,
    required bool canUndo,
    String? pendingBatchId,
  }) = _ReviewSnapshot;
}

@freezed
abstract class UndoResult with _$UndoResult {
  const factory({
    required ReviewItem item,
    required Decision restored,
    required ReviewSnapshot snapshot,
  }) = _UndoResult;
}
