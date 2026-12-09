import 'package:brick_clean/features/insights/domain/insights.dart';
import 'package:brick_clean/features/review/presentation/review_text.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:material_ui/material_ui.dart';

class StatsTotals extends StatelessWidget {
  const new({required this.stats, super.key});

  final ReviewStats stats;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BrickListItem(
          icon: Icons.local_fire_department_outlined,
          title: l10n.statsCurrentStreak(stats.currentStreak),
          subtitle: l10n.statsLongestStreak(stats.longestStreak),
        ),
        BrickListItem(
          icon: Icons.fact_check_outlined,
          title: l10n.statsReviewed(stats.reviewed),
          subtitle: l10n.statsKeptSkipped(stats.kept, stats.skipped),
        ),
        BrickListItem(
          icon: Icons.delete_outline,
          title: l10n.statsRemoved(stats.removed),
          subtitle: stats.removedUnknownSize == 0
              ? null
              : l10n.statsUnknownSize(stats.removedUnknownSize),
        ),
        BrickListItem(
          icon: Icons.sd_storage_outlined,
          title: l10n.statsFreed(l10n.bytes(stats.freedBytes)),
          subtitle: l10n.statsFreedDetail,
        ),
        if (stats.convertedBytes > 0) ...[
          BrickListItem(
            icon: Icons.compress_outlined,
            title: l10n.statsConverted(l10n.bytes(stats.convertedBytes)),
          ),
          BrickListItem(
            icon: Icons.summarize_outlined,
            title: l10n.statsTotal(
              l10n.bytes(stats.freedBytes + stats.convertedBytes),
            ),
          ),
        ],
      ],
    );
  }
}

class StatsSessions extends StatelessWidget {
  const new({required this.sessions, super.key});

  final List<SessionFigures> sessions;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (sessions.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BrickListItem(title: l10n.statsSessionsTitle),
        for (final (index, session) in sessions.indexed)
          BrickListItem(
            icon: session.open
                ? Icons.play_circle_outline
                : Icons.check_circle_outline,
            title: l10n.statsSession(index + 1),
            subtitle: l10n.statsSessionDetail(
              session.reviewed,
              session.removed,
              l10n.bytes(session.freedBytes + session.convertedBytes),
            ),
          ),
      ],
    );
  }
}
