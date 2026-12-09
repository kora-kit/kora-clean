import 'package:brick_clean/app/clock.dart';
import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/insights/data/insights_providers.dart';
import 'package:brick_clean/features/insights/domain/export_saver.dart';
import 'package:brick_clean/features/insights/domain/insights.dart';
import 'package:brick_clean/features/insights/domain/insights_failure.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'insights_controllers.g.dart';

@riverpod
Future<Result<ReviewStats, InsightsFailure>> reviewStats(Ref ref) =>
    ref.watch(insightsRepositoryProvider).stats(ref.watch(clockProvider)());

@riverpod
class ExportController extends _$ExportController {
  @override
  Result<SaveOutcome, InsightsFailure>? build() => null;

  bool _running = false;

  bool get running => _running;

  Future<void> export() async {
    if (_running) return;
    _running = true;
    state = null;
    final now = ref.read(clockProvider)();
    final result = await ref.read(dataExporterProvider).run(now);
    _running = false;
    if (ref.mounted) state = result;
  }
}
