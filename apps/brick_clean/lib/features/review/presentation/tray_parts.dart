import 'package:brick_clean/features/review/domain/removal_batch.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/presentation/review_text.dart';
import 'package:brick_clean/features/review/presentation/review_view.dart';
import 'package:brick_clean/features/review/presentation/tray_controller.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class TrayList extends StatelessWidget {
  const new({required this.sessionId, required this.view, super.key});

  final String sessionId;
  final TrayView view;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final summary = view.summary;
    final spacing = context.brick.spacing;
    return ListView(
      padding: EdgeInsets.symmetric(vertical: spacing.sm),
      children: [
        BrickHero(
          label: l10n.trayTitle,
          figure: l10n.traySize(summary),
          detail: l10n.trayEntry(summary.count, l10n.traySize(summary)),
        ),
        SizedBox(height: spacing.sm),
        if (summary.count > TrayBatchChoice.smallest)
          TrayBatchChoice(sessionId: sessionId, view: view),
        if (summary.unavailableCount > 0)
          BrickStatusBanner(
            message: l10n.trayUnavailable(summary.unavailableCount),
            icon: Icons.info_outline,
          ),
        if (summary.coveredFrames > 0)
          BrickStatusBanner(
            message: l10n.trayCoveredFrames(summary.coveredFrames),
            icon: Icons.burst_mode_outlined,
          ),
        for (final item in view.items)
          _TrayItem(sessionId: sessionId, item: item, enabled: !view.busy),
      ],
    );
  }
}

class TrayBatchChoice extends ConsumerWidget {
  const new({required this.sessionId, required this.view, super.key});

  static const smallest = 10;
  static const List<int> _sizes = [smallest, 50, 100];

  final String sessionId;
  final TrayView view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final count = view.summary.count;
    final chosen = view.batch.count;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BrickListItem(
          title: l10n.trayBatchSizeTitle,
          subtitle: l10n.trayBatchLeft(count - chosen),
        ),
        BrickSegmentedChoice<int>(
          selected: chosen,
          onChanged: (size) => ref
              .read(trayControllerProvider(sessionId).notifier)
              .chooseBatchSize(size == count ? null : size),
          segments: [
            for (final size in _sizes.where((size) => size < count))
              BrickSegment(value: size, label: l10n.trayBatchSizeOption(size)),
            BrickSegment(value: count, label: l10n.trayBatchAll),
          ],
        ),
      ],
    );
  }
}

class _TrayItem extends ConsumerWidget {
  const new({
    required this.sessionId,
    required this.item,
    required this.enabled,
  });

  final String sessionId;
  final ReviewItem item;
  final bool enabled;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(trayControllerProvider(sessionId).notifier);
    final date = MaterialLocalizations.of(context)
        .formatMediumDate(item.capturedAt.toLocal());
    return BrickListItem(
      icon: Icons.delete_outline,
      title: l10n.reviewCardLabel(l10n.kindTitle(item.kind), date),
      subtitle: l10n.itemSize(item.byteSize),
      trailing: Wrap(
        spacing: context.brick.spacing.xs,
        children: [
          BrickButton(
            label: l10n.trayKeep,
            variant: BrickButtonVariant.quiet,
            onPressed: enabled
                ? () => controller.setDecision(item, Decision.keep)
                : null,
          ),
          BrickButton(
            label: l10n.trayUndecide,
            variant: BrickButtonVariant.quiet,
            onPressed: enabled
                ? () => controller.setDecision(item, Decision.undecided)
                : null,
          ),
        ],
      ),
    );
  }
}

class BatchResultPanel extends ConsumerWidget {
  const new({required this.sessionId, required this.result, super.key});

  final String sessionId;
  final BatchResult result;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final lines = [
      if (result.removed > 0)
        l10n.resultRemoved(
          result.removed,
          l10n.knownSize(result.freedBytes, result.removedUnknownSize),
        ),
      if (result.stillPresent > 0) l10n.resultStillPresent(result.stillPresent),
      if (result.droppedUnavailable > 0)
        l10n.resultDropped(result.droppedUnavailable),
      if (result.removed == 0) l10n.resultUnchanged,
    ];
    if (result.outcome == BatchOutcome.allRemoved) {
      return BrickCelebration(
        icon: Icons.auto_awesome_rounded,
        figure: l10n.knownSize(result.freedBytes, result.removedUnknownSize),
        title: l10n.resultAllTitle,
        message: lines.join('\n'),
        actions: [
          BrickButton(
            label: l10n.resultDone,
            expand: true,
            onPressed: ref
                .read(trayControllerProvider(sessionId).notifier)
                .dismissResult,
          ),
        ],
      );
    }
    return BrickEmptyState(
      icon: switch (result.outcome) {
        BatchOutcome.allRemoved => Icons.check_circle_outline,
        BatchOutcome.someRemoved => Icons.rule,
        BatchOutcome.cancelled => Icons.undo,
        BatchOutcome.failed => Icons.error_outline,
      },
      title: switch (result.outcome) {
        BatchOutcome.allRemoved => l10n.resultAllTitle,
        BatchOutcome.someRemoved => l10n.resultSomeTitle,
        BatchOutcome.cancelled => l10n.resultCancelledTitle,
        BatchOutcome.failed => l10n.resultFailedTitle,
      },
      message: lines.join('\n'),
      action: BrickButton(
        label: l10n.resultDone,
        onPressed: ref
            .read(trayControllerProvider(sessionId).notifier)
            .dismissResult,
      ),
    );
  }
}
