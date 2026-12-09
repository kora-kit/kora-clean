import 'package:brick_clean/features/easy_wins/domain/scan.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'burst.freezed.dart';

@freezed
abstract class BurstFrameInfo with _$BurstFrameInfo {
  const factory({
    required String platformId,
    required bool userPicked,
    required DateTime capturedAt,
    required int width,
    required int height,
  }) = _BurstFrameInfo;
}

class BurstFrameSample {
  const new(this.info, this.preview);

  final BurstFrameInfo info;
  final PreviewPixels? preview;
}

@freezed
abstract class BurstChoice with _$BurstChoice {
  const factory({
    required ReviewItem item,
    required bool userPicked,
    required bool suggestKeep,
  }) = _BurstChoice;
}

@freezed
abstract class BurstPickerData with _$BurstPickerData {
  const factory({
    required ReviewItem representative,
    required List<BurstChoice> frames,
    String? bestShot,
  }) = _BurstPickerData;
}
