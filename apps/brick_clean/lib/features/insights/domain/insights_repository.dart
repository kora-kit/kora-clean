import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/insights/domain/insights.dart';
import 'package:brick_clean/features/insights/domain/insights_failure.dart';

typedef InsightsResult<T> = Future<Result<T, InsightsFailure>>;

abstract interface class InsightsRepository {
  InsightsResult<ReviewStats> stats(DateTime now);

  InsightsResult<WidgetFigures> widgetFigures(DateTime now);

  InsightsResult<ExportFile> export(DateTime now);
}
