import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/insights/domain/insights.dart';
import 'package:brick_clean/features/insights/domain/insights_failure.dart';
import 'package:brick_clean/features/insights/domain/insights_repository.dart';

class MemoryInsightsRepository implements InsightsRepository {
  new({
    this.reviewStats = const ReviewStats(
      reviewed: 0,
      kept: 0,
      skipped: 0,
      removed: 0,
      freedBytes: 0,
      removedUnknownSize: 0,
      currentStreak: 0,
      longestStreak: 0,
      sessions: [],
    ),
    this.figures = const WidgetFigures(
      year: 2026,
      month: 12,
      left: 0,
      reviewed: 0,
      currentStreak: 0,
    ),
    this.exportJson = '{}',
  });

  ReviewStats reviewStats;
  WidgetFigures figures;
  String exportJson;
  InsightsFailure? failure;
  final List<DateTime> asked = [];

  @override
  InsightsResult<ReviewStats> stats(DateTime now) => _answer(now, reviewStats);

  @override
  InsightsResult<WidgetFigures> widgetFigures(DateTime now) =>
      _answer(now, figures);

  @override
  InsightsResult<ExportFile> export(DateTime now) =>
      _answer(now, ExportFile(json: exportJson, byteSize: exportJson.length));

  Future<Result<T, InsightsFailure>> _answer<T>(DateTime now, T value) async {
    asked.add(now);
    final failure = this.failure;
    return failure == null ? Ok(value) : Err(failure);
  }
}
