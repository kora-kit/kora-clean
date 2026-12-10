import 'package:freezed_annotation/freezed_annotation.dart';

part 'library_item.freezed.dart';

enum MediaKind { photo, video }

enum CompoundKind { single, livePair, burst, rawPair, motionPhoto }

@freezed
abstract class LibraryItem with _$LibraryItem {
  const factory({
    required String platformId,
    required MediaKind kind,
    required DateTime capturedAt,
    required int pixelWidth,
    required int pixelHeight,
    required bool onDevice,
    @Default(CompoundKind.single) CompoundKind compound,
    @Default(1) int partCount,
    Duration? duration,
    int? byteSize,
    @Default(false) bool screenCapture,
    String? burstKey,
    @Default(false) bool favourite,
  }) = _LibraryItem;
}
