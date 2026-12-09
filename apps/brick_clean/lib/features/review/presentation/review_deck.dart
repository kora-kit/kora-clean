import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/convert/presentation/item_tools.dart';
import 'package:brick_clean/features/library_access/domain/library_item.dart';
import 'package:brick_clean/features/review/data/review_providers.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/domain/review_snapshot.dart';
import 'package:brick_clean/features/review/presentation/review_controller.dart';
import 'package:brick_clean/features/review/presentation/review_screen.dart';
import 'package:brick_clean/features/review/presentation/review_text.dart';
import 'package:brick_clean/features/review/presentation/review_view.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class ReviewDeck extends ConsumerWidget {
  const new({required this.target, required this.view, super.key});

  final ReviewTarget target;
  final ReviewView view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final snapshot = view.snapshot;
    final item = snapshot.next.first;
    final date = MaterialLocalizations.of(context)
        .formatMediumDate(item.capturedAt.toLocal());
    return Column(
      children: [
        Expanded(
          child: BrickSwipeDeck<Decision>(
            cardKey: item.assetId,
            cardLabel: l10n.reviewCardLabel(l10n.kindTitle(item.kind), date),
            card: _ReviewCard(item: item, date: date),
            enabled: !view.busy,
            onAction: ref
                .read(reviewControllerProvider(target).notifier)
                .decide,
            actions: [
              BrickDeckAction(
                value: Decision.remove,
                label: l10n.decisionRemove,
                icon: Icons.delete_outline,
                direction: BrickSwipeDirection.start,
                variant: BrickButtonVariant.danger,
              ),
              BrickDeckAction(
                value: Decision.skip,
                label: l10n.decisionSkip,
                icon: Icons.schedule,
                direction: BrickSwipeDirection.up,
              ),
              BrickDeckAction(
                value: Decision.keep,
                label: l10n.decisionKeep,
                icon: Icons.favorite_border,
                direction: BrickSwipeDirection.end,
                variant: BrickButtonVariant.primary,
              ),
            ],
          ),
        ),
        ItemTools(
          sessionId: snapshot.sessionId,
          item: item,
          enabled: !view.busy,
          onChanged: ref.read(reviewControllerProvider(target).notifier).reload,
        ),
        _TrayEntry(snapshot: snapshot),
      ],
    );
  }
}

class _ReviewCard extends ConsumerWidget {
  const new({required this.item, required this.date});

  final ReviewItem item;
  final String date;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final thumbnail = item.onDevice
        ? ref.watch(thumbnailProvider(item.platformId)).value
        : null;
    return BrickMediaTile(
      placeholderIcon: item.kind == MediaKind.video
          ? Icons.videocam_outlined
          : Icons.photo_outlined,
      image: thumbnail == null ? null : MemoryImage(thumbnail),
      caption: date,
      badges: [
        BrickBadge(label: l10n.itemSize(item.byteSize)),
        if (!item.onDevice)
          BrickBadge(
            label: l10n.reviewNotOnDevice,
            icon: Icons.cloud_outlined,
            tone: BrickBadgeTone.info,
          ),
        if (item.partCount > 1)
          BrickBadge(
            label: l10n.reviewCompound(item.partCount),
            icon: Icons.layers_outlined,
          ),
      ],
    );
  }
}

class _TrayEntry extends StatelessWidget {
  const new({required this.snapshot});

  final ReviewSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tray = snapshot.tray;
    return Padding(
      padding: EdgeInsets.only(
        top: context.brick.spacing.sm,
        bottom: context.brick.spacing.md,
      ),
      child: BrickCardItem(
        icon: Icons.inventory_2_rounded,
        hue: BrickHue.rose,
        title: l10n.trayEntry(tray.count, l10n.traySize(tray)),
        subtitle: l10n.reviewProgress(snapshot.position, snapshot.remaining),
        onTap: () => openTray(context, snapshot.sessionId),
      ),
    );
  }
}

class ReviewEnd extends ConsumerWidget {
  const new({required this.target, super.key});

  final ReviewTarget target;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final snapshot = switch (ref.watch(reviewControllerProvider(target))) {
      AsyncData(value: Ok(:final value)) => value.snapshot,
      _ => null,
    };
    if (snapshot == null) return const SizedBox.shrink();
    final tray = snapshot.tray;
    return BrickCelebration(
      icon: Icons.celebration_rounded,
      figure: tray.count == 0 ? null : l10n.traySize(tray),
      title: l10n.reviewEndTitle,
      message: l10n.trayEntry(tray.count, l10n.traySize(tray)),
      actions: [
        if (tray.count > 0)
          BrickButton(
            label: l10n.trayOpen,
            expand: true,
            onPressed: () => openTray(context, snapshot.sessionId),
          ),
      ],
    );
  }
}
