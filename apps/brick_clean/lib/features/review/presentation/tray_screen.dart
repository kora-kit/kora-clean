import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/review/domain/review_failure.dart';
import 'package:brick_clean/features/review/presentation/review_text.dart';
import 'package:brick_clean/features/review/presentation/review_view.dart';
import 'package:brick_clean/features/review/presentation/tray_controller.dart';
import 'package:brick_clean/features/review/presentation/tray_parts.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class TrayScreen extends ConsumerWidget {
  const new({required this.sessionId, super.key});

  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tray = ref.watch(trayControllerProvider(sessionId));
    final view = switch (tray) {
      AsyncData(value: Ok(:final value)) => value,
      _ => null,
    };
    final notice = view?.notice;
    final showCommit =
        view != null && view.result == null && view.items.isNotEmpty;
    return BrickScaffold(
      title: l10n.trayTitle,
      banner: notice == null
          ? null
          : BrickStatusBanner(
              message: l10n.reviewFailure(notice),
              tone: BrickTone.warning,
              icon: Icons.info_outline,
            ),
      primaryAction: showCommit
          ? _CommitButton(sessionId: sessionId, view: view)
          : null,
      body: BrickAsyncView<TrayView>(
        state: switch (tray) {
          AsyncData(value: Ok(:final value)) => BrickLoaded(value),
          AsyncData(value: Err(:final failure)) => BrickLoadFailed(failure),
          AsyncError() => const BrickLoadFailed(
            ReviewUnexpected('app.unexpected'),
          ),
          AsyncLoading() => const BrickLoading(),
        },
        isEmpty: (value) => value.result == null && value.items.isEmpty,
        data: (_, value) => value.result == null
            ? TrayList(sessionId: sessionId, view: value)
            : BatchResultPanel(sessionId: sessionId, result: value.result!),
        empty: (_) => BrickEmptyState(
          icon: Icons.inventory_2_outlined,
          title: l10n.trayEmptyTitle,
          message: l10n.trayEmptyMessage,
        ),
        error: (_, failure) => BrickEmptyState(
          icon: Icons.error_outline,
          title: l10n.reviewFailure(
            failure is ReviewFailure ? failure : const ReviewUnexpected('app'),
          ),
          action: BrickButton(
            label: l10n.reviewRetry,
            variant: BrickButtonVariant.secondary,
            onPressed: () => ref.invalidate(trayControllerProvider(sessionId)),
          ),
        ),
      ),
    );
  }
}

class _CommitButton extends ConsumerWidget {
  const new({required this.sessionId, required this.view});

  final String sessionId;
  final TrayView view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final batch = view.batch;
    final count = batch.count;
    return BrickButton(
      label: l10n.trayCommit(count),
      icon: Icons.delete_outline,
      variant: BrickButtonVariant.danger,
      expand: true,
      loading: view.busy,
      onPressed: view.busy || view.pending
          ? null
          : () async {
              final confirmed = await BrickConfirmSheet.show(
                context: context,
                title: l10n.trayConfirmTitle(count),
                message:
                    '${l10n.trayConfirmMessage(l10n.traySize(batch))} '
                    '${l10n.trayConfirmRequests(view.requests)}',
                confirmLabel: l10n.trayConfirm,
                cancelLabel: l10n.trayCancel,
              );
              if (confirmed) {
                await ref
                    .read(trayControllerProvider(sessionId).notifier)
                    .commit();
              }
            },
    );
  }
}
