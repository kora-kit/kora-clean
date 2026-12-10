import 'package:kora_clean/features/insights/domain/insights.dart';
import 'package:kora_clean/features/review/presentation/review_text.dart';
import 'package:kora_clean/l10n/app_localizations.dart';
import 'package:kora_ui/kora_ui.dart';
import 'package:material_ui/material_ui.dart';

class StatsTotals extends StatelessWidget {
  const new({required this.stats, super.key});

  final ReviewStats stats;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final spacing = context.kora.spacing;
    final cleared = stats.freedBytes + stats.convertedBytes;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: spacing.sm),
        KoraHero(
          label: l10n.homeHeroLabel,
          figure: l10n.bytes(cleared),
          detail: l10n.statsReviewed(stats.reviewed),
        ),
        SizedBox(height: spacing.md),
        _StatCard(
          icon: Icons.local_fire_department_rounded,
          hue: KoraHue.ember,
          title: l10n.statsCurrentStreak(stats.currentStreak),
          subtitle: l10n.statsLongestStreak(stats.longestStreak),
        ),
        _StatCard(
          icon: Icons.fact_check_rounded,
          hue: KoraHue.accent,
          title: l10n.statsReviewed(stats.reviewed),
          subtitle: l10n.statsKeptSkipped(stats.kept, stats.skipped),
        ),
        _StatCard(
          icon: Icons.delete_rounded,
          hue: KoraHue.rose,
          title: l10n.statsRemoved(stats.removed),
          subtitle: stats.removedUnknownSize == 0
              ? null
              : l10n.statsUnknownSize(stats.removedUnknownSize),
        ),
        _StatCard(
          icon: Icons.sd_storage_rounded,
          hue: KoraHue.cobalt,
          title: l10n.statsFreed(l10n.bytes(stats.freedBytes)),
          subtitle: l10n.statsFreedDetail,
        ),
        if (stats.convertedBytes > 0) ...[
          _StatCard(
            icon: Icons.compress_rounded,
            hue: KoraHue.violet,
            title: l10n.statsConverted(l10n.bytes(stats.convertedBytes)),
          ),
          _StatCard(
            icon: Icons.summarize_rounded,
            hue: KoraHue.slate,
            title: l10n.statsTotal(l10n.bytes(cleared)),
          ),
        ],
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const new({
    required this.icon,
    required this.hue,
    required this.title,
    this.subtitle,
  });

  final IconData icon;
  final KoraHue hue;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.kora.spacing.sm),
      child: KoraCardItem(
        icon: icon,
        hue: hue,
        title: title,
        subtitle: subtitle,
      ),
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
        KoraSectionHeader(title: l10n.statsSessionsTitle),
        for (final (index, session) in sessions.indexed)
          _StatCard(
            hue: session.open ? KoraHue.accent : KoraHue.slate,
            icon: session.open
                ? Icons.play_circle_rounded
                : Icons.check_circle_rounded,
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
