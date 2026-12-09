import 'package:brick_clean/app/clock.dart';
import 'package:brick_clean/app/engine_providers.dart';
import 'package:brick_clean/features/insights/data/bridge_insights_repository.dart';
import 'package:brick_clean/features/insights/data/channel_home_widget_publisher.dart';
import 'package:brick_clean/features/insights/data/file_picker_export_saver.dart';
import 'package:brick_clean/features/insights/domain/data_exporter.dart';
import 'package:brick_clean/features/insights/domain/export_saver.dart';
import 'package:brick_clean/features/insights/domain/home_widget_publisher.dart';
import 'package:brick_clean/features/insights/domain/home_widget_sync.dart';
import 'package:brick_clean/features/insights/domain/insights_repository.dart';
import 'package:brick_clean/features/library_access/data/library_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'insights_providers.g.dart';

@Riverpod(keepAlive: true)
InsightsRepository insightsRepository(Ref ref) =>
    BridgeInsightsRepository(() => ref.read(cleanEngineProvider.future));

@Riverpod(keepAlive: true)
ExportSaver exportSaver(Ref ref) => const FilePickerExportSaver();

@Riverpod(keepAlive: true)
HomeWidgetPublisher homeWidgetPublisher(Ref ref) =>
    const ChannelHomeWidgetPublisher();

@Riverpod(keepAlive: true)
DataExporter dataExporter(Ref ref) => DataExporter(
  ref.watch(insightsRepositoryProvider),
  ref.watch(exportSaverProvider),
);

@Riverpod(keepAlive: true)
HomeWidgetSync homeWidgetSync(Ref ref) => HomeWidgetSync(
  ref.watch(insightsRepositoryProvider),
  ref.watch(homeWidgetPublisherProvider),
  now: ref.watch(clockProvider),
  seesLibrary: () async =>
      (await ref.read(photoLibraryGatewayProvider).currentAccess()).seesLibrary,
);
