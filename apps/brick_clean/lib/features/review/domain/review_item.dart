import 'package:brick_clean/features/library_access/domain/library_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'review_item.freezed.dart';

enum Decision { keep, remove, skip, undecided }

@freezed
abstract class ReviewItem with _$ReviewItem {
  const factory({
    required String assetId,
    required String platformId,
    required MediaKind kind,
    required DateTime capturedAt,
    required bool onDevice,
    @Default(CompoundKind.single) CompoundKind compound,
    @Default(1) int partCount,
    int? byteSize,
    Duration? duration,
    @Default(false) bool favourite,
    @Default(false) bool protected,
  }) = _ReviewItem;
}
