import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/app/review_route.dart';
import 'package:brick_clean/features/easy_wins/domain/duplicate_group.dart';
import 'package:brick_clean/features/easy_wins/domain/scan.dart';
import 'package:brick_clean/features/easy_wins/presentation/duplicate_group_card.dart';
import 'package:brick_clean/features/easy_wins/presentation/easy_wins_controller.dart';
import 'package:brick_clean/features/easy_wins/presentation/easy_wins_text.dart';
import 'package:brick_clean/features/easy_wins/presentation/easy_wins_view.dart';
import 'package:brick_clean/features/easy_wins/presentation/suggestion_parts.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SuggestionSection extends ConsumerWidget {
  const new({required this.kind, required this.icon, super.key});

  final SuggestionKind kind;
  final IconData icon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(easyWinsControllerProvider);
    final spacing = context.brick.spacing;
    return Padding(
      padding: EdgeInsets.only(bottom: spacing.sm),
      child: BrickCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _SectionTitle(kind: kind, icon: icon),
            SizedBox(height: spacing.md),
            switch (state) {
              AsyncData(value: Ok(:final value)) => _SectionBody(
                kind: kind,
                view: value,
              ),
              AsyncData(value: Err(:final failure)) => BrickStatusBanner(
                message: l10n.easyWinsFailure(failure),
                tone: BrickTone.danger,
                icon: Icons.error_outline,
                action: BrickButton(
                  label: l10n.reviewRetry,
                  variant: BrickButtonVariant.quiet,
                  onPressed: () => ref.invalidate(easyWinsControllerProvider),
                ),
              ),
              AsyncError() => BrickStatusBanner(
                message: l10n.reviewFailureUnexpected('app'),
                tone: BrickTone.danger,
              ),
              AsyncLoading() => BrickProgress(
                label: l10n.suggestionScanning(kind),
              ),
            },
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const new({required this.kind, required this.icon});

  final SuggestionKind kind;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.brick;
    return Row(
      children: [
        BrickIconTile(icon: icon, hue: BrickHue.cobalt),
        SizedBox(width: tokens.spacing.sm + tokens.spacing.xs),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.suggestionTitle(kind),
                style: tokens.typography.heading.copyWith(
                  color: tokens.colors.onSurface,
                ),
              ),
              Text(
                l10n.suggestionExplain(kind),
                style: tokens.typography.caption.copyWith(
                  color: tokens.colors.muted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SectionBody extends ConsumerWidget {
  const new({required this.kind, required this.view});

  final SuggestionKind kind;
  final EasyWinsView view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(easyWinsControllerProvider.notifier);
    final list = view.lists[kind];
    final notice = view.noticeKind == kind ? view.notice : null;
    final traySessionId = view.trayKind == kind ? view.traySessionId : null;
    final scanning = view.scanning == kind;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (notice != null)
          BrickStatusBanner(
            message: l10n.easyWinsFailure(notice),
            tone: BrickTone.warning,
            icon: Icons.info_outline,
          ),
        if (traySessionId != null) TrayAddedBanner(sessionId: traySessionId),
        if (scanning)
          ScanProgressView(
            kind: kind,
            view: view,
            onStop: controller.cancelScan,
          )
        else
          BrickButton(
            label: list == null
                ? l10n.suggestionScan(kind)
                : l10n.identicalScanAgain,
            icon: Icons.manage_search,
            variant: list == null
                ? BrickButtonVariant.primary
                : BrickButtonVariant.secondary,
            onPressed: view.idle ? () => controller.scan(kind) : null,
          ),
        if (list != null && !scanning)
          _ListBody(kind: kind, view: view, list: list),
      ],
    );
  }
}

class _ListBody extends StatelessWidget {
  const new({required this.kind, required this.view, required this.list});

  final SuggestionKind kind;
  final EasyWinsView view;
  final DuplicateList list;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (list.notScanned > 0)
          BrickListItem(
            icon: Icons.hourglass_empty,
            title: l10n.identicalNotScanned(list.notScanned),
          ),
        if (kind == SuggestionKind.softShots)
          BrickListItem(
            icon: Icons.blur_on,
            title: l10n.softShotsOpen,
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(
              ReviewRoute.encode(
                const ReviewTarget(
                  queue: ReviewQueue.softShots(),
                  filter: MediaFilter.all,
                ),
              ),
            ),
          )
        else if (list.groups.isEmpty)
          BrickListItem(
            icon: Icons.check_circle_outline,
            title: kind == SuggestionKind.identical
                ? l10n.identicalNone
                : l10n.suggestionNone,
          ),
        for (final group in list.groups)
          DuplicateGroupCard(
            kind: kind,
            group: group,
            keepers: view.keepersOf(group),
            enabled: view.idle,
          ),
      ],
    );
  }
}
