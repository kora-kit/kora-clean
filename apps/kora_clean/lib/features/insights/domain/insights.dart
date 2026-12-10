import 'package:freezed_annotation/freezed_annotation.dart';

part 'insights.freezed.dart';

@freezed
abstract class SessionFigures with _$SessionFigures {
  const factory({
    required String sessionId,
    required bool open,
    required int reviewed,
    required int kept,
    required int skipped,
    required int removed,
    required int freedBytes,
    required int removedUnknownSize,
    @Default(0) int convertedBytes,
  }) = _SessionFigures;
}

@freezed
abstract class ReviewStats with _$ReviewStats {
  const factory({
    required int reviewed,
    required int kept,
    required int skipped,
    required int removed,
    required int freedBytes,
    required int removedUnknownSize,
    required int currentStreak,
    required int longestStreak,
    required List<SessionFigures> sessions,
    @Default(0) int convertedBytes,
  }) = _ReviewStats;
}

@freezed
abstract class WidgetFigures with _$WidgetFigures {
  const factory({
    required int year,
    required int month,
    required int left,
    required int reviewed,
    required int currentStreak,
  }) = _WidgetFigures;
}

@freezed
abstract class ExportFile with _$ExportFile {
  const factory({required String json, required int byteSize}) = _ExportFile;
}
