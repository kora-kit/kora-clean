import 'package:freezed_annotation/freezed_annotation.dart';

part 'removal_batch.freezed.dart';

enum BatchOutcome { allRemoved, someRemoved, cancelled, failed }

@freezed
abstract class PreparedBatch with _$PreparedBatch {
  const factory({
    required String batchId,
    required List<String> platformIds,
    required int knownBytes,
    required int unknownSizeCount,
    required int requests,
    @Default(0) int leftCount,
    @Default(0) int leftKnownBytes,
  }) = _PreparedBatch;
}

@freezed
abstract class BatchResult with _$BatchResult {
  const factory({
    required BatchOutcome outcome,
    required int removed,
    required int stillPresent,
    required int droppedUnavailable,
    required int freedBytes,
    required int removedUnknownSize,
  }) = _BatchResult;
}

@freezed
abstract class PendingBatch with _$PendingBatch {
  const factory({required String batchId, required List<String> platformIds}) =
      _PendingBatch;
}
