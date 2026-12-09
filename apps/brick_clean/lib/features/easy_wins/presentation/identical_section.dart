import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/app/review_route.dart';
import 'package:brick_clean/features/easy_wins/domain/duplicate_group.dart';
import 'package:brick_clean/features/easy_wins/presentation/duplicate_group_card.dart';
import 'package:brick_clean/features/easy_wins/presentation/easy_wins_controller.dart';
import 'package:brick_clean/features/easy_wins/presentation/easy_wins_text.dart';
import 'package:brick_clean/features/easy_wins/presentation/easy_wins_view.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class IdenticalSection extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(easyWinsControllerProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BrickListItem(
          icon: Icons.file_copy_outlined,
          title: l10n.queueIdentical,
          subtitle: l10n.identicalExplain,
        ),
        switch (state) {
          AsyncData(value: Ok(:final value)) => _IdenticalBody(view: value),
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
          AsyncLoading() => BrickProgress(label: l10n.identicalScanning),
        },
      ],
    );
  }
}

class _IdenticalBody extends ConsumerWidget {
  const new({required this.view});

  final EasyWinsView view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(easyWinsControllerProvider.notifier);
    final list = view.duplicates;
    final notice = view.notice;
    final traySessionId = view.traySessionId;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (notice != null)
          BrickStatusBanner(
            message: l10n.easyWinsFailure(notice),
            tone: BrickTone.warning,
            icon: Icons.info_outline,
          ),
        if (traySessionId != null)
          BrickStatusBanner(
            message: l10n.identicalAdded,
            tone: BrickTone.success,
            icon: Icons.check_circle_outline,
            action: BrickButton(
              label: l10n.identicalOpenTray,
              variant: BrickButtonVariant.quiet,
              onPressed: () => context.push(ReviewRoute.tray(traySessionId)),
            ),
          ),
        if (view.scanning)
          _ScanProgress(view: view, onStop: controller.cancelScan)
        else
          BrickButton(
            label: list == null ? l10n.identicalScan : l10n.identicalScanAgain,
            icon: Icons.manage_search,
            variant: list == null
                ? BrickButtonVariant.primary
                : BrickButtonVariant.secondary,
            onPressed: view.busy ? null : controller.scan,
          ),
        if (list != null && !view.scanning) _GroupList(view: view, list: list),
      ],
    );
  }
}

class _ScanProgress extends StatelessWidget {
  const new({required this.view, required this.onStop});

  final EasyWinsView view;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final progress = view.progress;
    final total = progress?.total ?? 0;
    return BrickProgress(
      label: l10n.identicalScanning,
      value: progress == null || total == 0 ? null : progress.finished / total,
      detail: progress == null
          ? null
          : l10n.identicalProgress(progress.finished, total),
      cancelLabel: l10n.identicalStop,
      onCancel: onStop,
    );
  }
}

class _GroupList extends StatelessWidget {
  const new({required this.view, required this.list});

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
        if (list.groups.isEmpty)
          BrickListItem(
            icon: Icons.check_circle_outline,
            title: l10n.identicalNone,
          ),
        for (final group in list.groups)
          DuplicateGroupCard(
            group: group,
            keepers: view.keepersOf(group),
            enabled: !view.busy,
          ),
      ],
    );
  }
}
