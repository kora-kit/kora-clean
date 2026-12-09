import 'package:brick_clean/features/review/domain/removal_batch.dart';
import 'package:brick_clean/features/review/domain/review_failure.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/domain/review_snapshot.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'review_view.freezed.dart';

@freezed
abstract class ReviewView with _$ReviewView {
  const factory({
    required ReviewSnapshot snapshot,
    @Default(false) bool busy,
    ReviewFailure? notice,
  }) = _ReviewView;
}

@freezed
abstract class TrayView with _$TrayView {
  const factory({
    required List<ReviewItem> items,
    required TraySummary summary,
    required int requests,
    @Default(false) bool pending,
    @Default(false) bool busy,
    BatchResult? result,
    ReviewFailure? notice,
  }) = _TrayView;
}
