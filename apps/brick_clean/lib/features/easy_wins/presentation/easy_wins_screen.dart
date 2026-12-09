import 'package:brick_clean/app/review_route.dart';
import 'package:brick_clean/app/unlock_providers.dart';
import 'package:brick_clean/features/easy_wins/presentation/easy_wins_text.dart';
import 'package:brick_clean/features/easy_wins/presentation/identical_section.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/presentation/review_text.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class EasyWinsScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return BrickScaffold(
      title: l10n.easyWinsTitle,
      body: LifetimeUnlockGate(
        store: ref.watch(unlockStoreProvider),
        unlocked: (_) => const _EasyWinsLists(),
        locked: (_, _) => const _UnlockOffer(),
      ),
    );
  }
}

class _EasyWinsLists extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListView(
      children: [
        _QueueEntry(
          queue: const ReviewQueue.screenCaptures(),
          icon: Icons.screenshot_outlined,
          detail: l10n.easyWinsScreenCapturesDetail,
        ),
        _QueueEntry(
          queue: const ReviewQueue.largeVideos(),
          icon: Icons.video_file_outlined,
          detail: l10n.easyWinsLargeVideosDetail,
        ),
        const IdenticalSection(),
      ],
    );
  }
}

class _QueueEntry extends StatelessWidget {
  const new({required this.queue, required this.icon, required this.detail});

  final ReviewQueue queue;
  final IconData icon;
  final String detail;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BrickListItem(
      icon: icon,
      title: l10n.queueTitle(queue),
      subtitle: detail,
      trailing: const Icon(Icons.chevron_right),
      onTap: () => context.push(
        ReviewRoute.encode(ReviewTarget(queue: queue, filter: MediaFilter.all)),
      ),
    );
  }
}

class _UnlockOffer extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final attempt = ref.watch(unlockActionProvider);
    final action = ref.read(unlockActionProvider.notifier);
    final failure = attempt.failure;
    return SingleChildScrollView(
      child: BrickUnlockPanel(
        headline: l10n.unlockHeadline,
        benefits: [l10n.unlockBenefitLists, l10n.unlockBenefitOnce],
        buyLabel: l10n.unlockBuy,
        restoreLabel: l10n.unlockRestore,
        onBuy: action.buy,
        onRestore: action.restore,
        busy: attempt.busy,
        notice: failure == null ? null : l10n.unlockFailure(failure),
      ),
    );
  }
}
