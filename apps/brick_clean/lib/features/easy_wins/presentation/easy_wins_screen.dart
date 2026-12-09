import 'package:brick_clean/app/review_route.dart';
import 'package:brick_clean/features/easy_wins/domain/scan.dart';
import 'package:brick_clean/features/easy_wins/presentation/suggestion_section.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/presentation/review_text.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class EasyWinsScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BrickScaffold(
      title: l10n.easyWinsTitle,
      body: const _EasyWinsLists(),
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
