import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kora_clean/app/result.dart';
import 'package:kora_clean/features/library_access/domain/library_item.dart';
import 'package:kora_clean/features/review/data/review_providers.dart';
import 'package:kora_clean/features/review/domain/review_failure.dart';
import 'package:kora_clean/features/review/domain/review_item.dart';
import 'package:kora_clean/features/review/domain/review_queue.dart';
import 'package:kora_clean/features/review/presentation/review_grid_controller.dart';
import 'package:kora_clean/features/review/presentation/review_text.dart';
import 'package:kora_clean/l10n/app_localizations.dart';
import 'package:kora_ui/kora_ui.dart';
import 'package:material_ui/material_ui.dart';

class ReviewGrid extends ConsumerWidget {
  const new({required this.target, super.key});

  final ReviewTarget target;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final grid = ref.watch(reviewGridControllerProvider(target));
    return KoraAsyncView<GridState>(
      state: switch (grid) {
        AsyncData(value: Ok(:final value)) => KoraLoaded(value),
        AsyncData(value: Err(:final failure)) => KoraLoadFailed(failure),
        AsyncError() => const KoraLoadFailed(
          ReviewUnexpected('app.unexpected'),
        ),
        AsyncLoading() => const KoraLoading(),
      },
      isEmpty: (value) => value.items.isEmpty,
      data: (_, value) => _Grid(target: target, view: value),
      empty: (context) => KoraEmptyState(
        icon: Icons.check_circle_outline,
        title: AppLocalizations.of(context).reviewEmptyQueueTitle,
      ),
      error: (context, failure) => KoraEmptyState(
        icon: Icons.error_outline,
        title: AppLocalizations.of(context).reviewFailure(
          failure is ReviewFailure ? failure : const ReviewUnexpected('app'),
        ),
      ),
    );
  }
}

class _Grid extends ConsumerWidget {
  const new({required this.target, required this.view});

  final ReviewTarget target;
  final GridState view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(reviewGridControllerProvider(target).notifier);
    final localizations = MaterialLocalizations.of(context);
    final notice = view.notice;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (notice != null)
          KoraStatusBanner(
            message: switch (notice) {
              GridFailed(:final failure) => l10n.reviewFailure(failure),
              GridDropped(:final count) => l10n.gridDropped(count),
              GridLeftTray(:final count) => l10n.protectLeftTray(count),
            },
            tone: notice is GridFailed ? KoraTone.warning : KoraTone.neutral,
            icon: Icons.info_outline,
          ),
        _SelectionBar(target: target, view: view),
        Expanded(
          child: KoraTileGrid<ReviewItem>(
            items: view.items,
            keyOf: (item) => item.assetId,
            labelOf: (item) => l10n.gridItemLabel(
              l10n.kindTitle(item.kind),
              localizations.formatMediumDate(item.capturedAt.toLocal()),
            ),
            tileBuilder: (_, item) => _GridTile(item: item),
            selected: view.selected,
            selecting: true,
            onToggle: view.busy ? null : controller.toggle,
            onDragSelect: view.busy ? null : controller.select,
          ),
        ),
      ],
    );
  }
}

class _SelectionBar extends ConsumerWidget {
  const new({required this.target, required this.view});

  final ReviewTarget target;
  final GridState view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(reviewGridControllerProvider(target).notifier);
    final ready = !view.busy && view.selected.isNotEmpty;
    return Padding(
      padding: EdgeInsets.all(context.kora.spacing.sm),
      child: Wrap(
        spacing: context.kora.spacing.xs,
        runSpacing: context.kora.spacing.xs,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(l10n.gridSelected(view.selected.length)),
          KoraButton(
            label: l10n.gridSelectAll,
            variant: KoraButtonVariant.quiet,
            onPressed: view.busy ? null : controller.selectAll,
          ),
          KoraButton(
            label: l10n.gridClearSelection,
            variant: KoraButtonVariant.quiet,
            onPressed: ready ? controller.clear : null,
          ),
          KoraButton(
            label: l10n.decisionKeep,
            icon: Icons.favorite_border,
            variant: KoraButtonVariant.secondary,
            onPressed: ready ? () => controller.decide(Decision.keep) : null,
          ),
          KoraButton(
            label: l10n.decisionRemove,
            icon: Icons.delete_outline,
            variant: KoraButtonVariant.danger,
            onPressed: ready ? () => controller.decide(Decision.remove) : null,
          ),
          KoraButton(
            label: l10n.decisionSkip,
            icon: Icons.schedule,
            variant: KoraButtonVariant.secondary,
            onPressed: ready ? () => controller.decide(Decision.skip) : null,
          ),
          KoraButton(
            label: l10n.gridProtect,
            icon: Icons.shield_outlined,
            variant: KoraButtonVariant.secondary,
            onPressed: ready ? controller.protect : null,
          ),
        ],
      ),
    );
  }
}

class _GridTile extends ConsumerWidget {
  const new({required this.item});

  final ReviewItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final thumbnail = item.onDevice
        ? ref.watch(thumbnailProvider(item.platformId)).value
        : null;
    return KoraMediaTile(
      placeholderIcon: item.kind == MediaKind.video
          ? Icons.videocam_outlined
          : Icons.photo_outlined,
      image: thumbnail == null ? null : MemoryImage(thumbnail),
      badges: [
        if (item.favourite)
          KoraBadge(label: l10n.reviewFavourite, icon: Icons.star_outline),
      ],
    );
  }
}
