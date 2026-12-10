import 'package:go_router/go_router.dart';
import 'package:kora_clean/app/review_route.dart';
import 'package:kora_clean/features/easy_wins/domain/scan.dart';
import 'package:kora_clean/features/easy_wins/presentation/suggestion_section.dart';
import 'package:kora_clean/features/review/domain/review_queue.dart';
import 'package:kora_clean/features/review/presentation/review_text.dart';
import 'package:kora_clean/l10n/app_localizations.dart';
import 'package:kora_ui/kora_ui.dart';
import 'package:material_ui/material_ui.dart';

class EasyWinsScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return KoraScaffold(
      title: l10n.easyWinsTitle,
      largeTitle: true,
      subtitle: l10n.homeQuickWinsDetail,
      body: const _EasyWinsLists(),
    );
  }
}

class _EasyWinsLists extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final spacing = context.kora.spacing;
    return ListView(
      padding: EdgeInsets.symmetric(vertical: spacing.sm),
      children: [
        _QueueEntry(
          queue: const ReviewQueue.screenCaptures(),
          icon: Icons.screenshot_rounded,
          hue: KoraHue.amber,
          detail: l10n.easyWinsScreenCapturesDetail,
        ),
        _QueueEntry(
          queue: const ReviewQueue.largeVideos(),
          icon: Icons.video_file_rounded,
          hue: KoraHue.rose,
          detail: l10n.easyWinsLargeVideosDetail,
        ),
        const SuggestionSection(
          kind: SuggestionKind.identical,
          icon: Icons.file_copy_outlined,
        ),
        const SuggestionSection(
          kind: SuggestionKind.lookAlike,
          icon: Icons.burst_mode_outlined,
        ),
        const SuggestionSection(
          kind: SuggestionKind.screenLookAlike,
          icon: Icons.screenshot_monitor_outlined,
        ),
        const SuggestionSection(
          kind: SuggestionKind.videoLookAlike,
          icon: Icons.video_library_outlined,
        ),
        const SuggestionSection(
          kind: SuggestionKind.softShots,
          icon: Icons.blur_on,
        ),
      ],
    );
  }
}

class _QueueEntry extends StatelessWidget {
  const new({
    required this.queue,
    required this.icon,
    required this.hue,
    required this.detail,
  });

  final ReviewQueue queue;
  final IconData icon;
  final KoraHue hue;
  final String detail;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: context.kora.spacing.sm),
      child: KoraCardItem(
        icon: icon,
        hue: hue,
        title: l10n.queueTitle(queue),
        subtitle: detail,
        onTap: () => context.push(
          ReviewRoute.encode(
            ReviewTarget(queue: queue, filter: MediaFilter.all),
          ),
        ),
      ),
    );
  }
}
