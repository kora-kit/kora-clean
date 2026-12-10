import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kora_clean/app/result.dart';
import 'package:kora_clean/app/review_route.dart';
import 'package:kora_clean/features/insights/presentation/insights_controllers.dart';
import 'package:kora_clean/features/review/domain/review_queue.dart';
import 'package:kora_clean/features/review/presentation/review_queue_list.dart';
import 'package:kora_clean/features/review/presentation/review_text.dart';
import 'package:kora_clean/l10n/app_localizations.dart';
import 'package:kora_ui/kora_ui.dart';
import 'package:material_ui/material_ui.dart';

class HomeHero extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final stats = switch (ref.watch(reviewStatsProvider)) {
      AsyncData(value: Ok(:final value)) => value,
      _ => null,
    };
    final cleared = stats == null ? 0 : stats.freedBytes + stats.convertedBytes;
    final filter = ref.watch(reviewFilterChoiceProvider);
    return KoraHero(
      label: l10n.homeHeroLabel,
      figure: l10n.bytes(cleared),
      detail: stats == null || stats.reviewed == 0
          ? l10n.homeHeroEmpty
          : l10n.statsCurrentStreak(stats.currentStreak),
      action: KoraButton(
        label: l10n.homeHeroStart,
        variant: KoraButtonVariant.inverse,
        expand: true,
        onPressed: () => context.push(
          ReviewRoute.encode(
            ReviewTarget(queue: const ReviewQueue.newest(), filter: filter),
          ),
        ),
      ),
    );
  }
}
