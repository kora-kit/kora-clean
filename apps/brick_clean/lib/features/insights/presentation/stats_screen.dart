import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/insights/domain/insights.dart';
import 'package:brick_clean/features/insights/domain/insights_failure.dart';
import 'package:brick_clean/features/insights/presentation/export_section.dart';
import 'package:brick_clean/features/insights/presentation/insights_controllers.dart';
import 'package:brick_clean/features/insights/presentation/insights_text.dart';
import 'package:brick_clean/features/insights/presentation/stats_parts.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class StatsScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final stats = ref.watch(reviewStatsProvider);
    return BrickScaffold(
      title: l10n.statsTitle,
      body: BrickAsyncView<ReviewStats>(
        state: switch (stats) {
          AsyncData(value: Ok(:final value)) => BrickLoaded(value),
          AsyncData(value: Err(:final failure)) => BrickLoadFailed(failure),
          AsyncError(:final error) => BrickLoadFailed(error),
          AsyncLoading() => const BrickLoading(),
        },
        isEmpty: (value) => value.reviewed == 0 && value.sessions.isEmpty,
        data: (_, value) => ListView(
          children: [
            StatsTotals(stats: value),
            StatsSessions(sessions: value.sessions),
            const ExportSection(),
          ],
        ),
        empty: (_) => ListView(
          children: [
            BrickEmptyState(
              icon: Icons.insights_outlined,
              title: l10n.statsEmptyTitle,
              message: l10n.statsEmptyMessage,
            ),
            const ExportSection(),
          ],
        ),
        error: (_, error) => BrickEmptyState(
          icon: Icons.error_outline,
          title: error is InsightsFailure
              ? l10n.insightsFailure(error)
              : l10n.reviewFailureUnexpected('app'),
          action: BrickButton(
            label: l10n.reviewRetry,
            variant: BrickButtonVariant.secondary,
            onPressed: () => ref.invalidate(reviewStatsProvider),
          ),
        ),
      ),
    );
  }
}
