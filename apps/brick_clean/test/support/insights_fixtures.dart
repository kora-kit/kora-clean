import 'package:brick_clean/features/insights/data/insights_providers.dart';
import 'package:brick_clean/features/insights/data/memory_export_saver.dart';
import 'package:brick_clean/features/insights/data/memory_home_widget_publisher.dart';
import 'package:brick_clean/features/insights/data/memory_insights_repository.dart';
import 'package:brick_clean/features/insights/domain/home_widget_sync.dart';
import 'package:flutter_riverpod/misc.dart';

List<Override> insightsOverrides({
  MemoryInsightsRepository? repository,
  MemoryExportSaver? saver,
  MemoryHomeWidgetPublisher? publisher,
  bool seesLibrary = true,
}) {
  final insights = repository ?? MemoryInsightsRepository();
  final widget = publisher ?? MemoryHomeWidgetPublisher();
  return [
    insightsRepositoryProvider.overrideWithValue(insights),
    exportSaverProvider.overrideWithValue(saver ?? MemoryExportSaver()),
    homeWidgetPublisherProvider.overrideWithValue(widget),
    homeWidgetSyncProvider.overrideWithValue(
      HomeWidgetSync(
        insights,
        widget,
        now: () => DateTime(2026, 12, 9),
        seesLibrary: () async => seesLibrary,
      ),
    ),
  ];
}
