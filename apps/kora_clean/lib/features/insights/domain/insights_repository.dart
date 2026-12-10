import 'package:kora_clean/app/result.dart';
import 'package:kora_clean/features/insights/domain/insights.dart';
import 'package:kora_clean/features/insights/domain/insights_failure.dart';

typedef InsightsResult<T> = Future<Result<T, InsightsFailure>>;

abstract interface class InsightsRepository {
  InsightsResult<ReviewStats> stats(DateTime now);

  InsightsResult<WidgetFigures> widgetFigures(DateTime now);

  InsightsResult<ExportFile> export(DateTime now);
}
