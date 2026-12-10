import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kora_clean/features/easy_wins/domain/duplicate_group.dart';
import 'package:kora_clean/features/easy_wins/domain/scan.dart';
import 'package:kora_clean/features/easy_wins/presentation/easy_wins_controller.dart';
import 'package:kora_clean/features/easy_wins/presentation/easy_wins_text.dart';
import 'package:kora_clean/features/review/presentation/review_text.dart';
import 'package:kora_clean/l10n/app_localizations.dart';
import 'package:kora_ui/kora_ui.dart';
import 'package:material_ui/material_ui.dart';

class DuplicateGroupCard extends ConsumerWidget {
  const new({
    required this.kind,
    required this.group,
    required this.keepers,
    required this.enabled,
    super.key,
  });

  final SuggestionKind kind;
  final DuplicateGroup group;
  final Set<String> keepers;
  final bool enabled;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(easyWinsControllerProvider.notifier);
    final freed = group.members
        .where((m) => !keepers.contains(m.item.assetId))
        .map((m) => m.item.byteSize ?? 0)
        .fold(0, (sum, size) => sum + size);
    return Padding(
      padding: EdgeInsets.only(top: context.kora.spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          KoraListItem(
            title: l10n.groupTitle(kind, group.members.length),
            subtitle: l10n.groupDetail(kind, l10n.bytes(freed)),
          ),
          for (final member in group.members)
            _MemberRow(
              member: member,
              keep: keepers.contains(member.item.assetId),
              bestShot: member.item.assetId == group.bestShot,
              onTap: enabled
                  ? () => controller.toggleKeep(group, member.item.assetId)
                  : null,
            ),
          Wrap(
            alignment: WrapAlignment.end,
            spacing: context.kora.spacing.sm,
            children: [
              KoraButton(
                label: l10n.identicalHide,
                variant: KoraButtonVariant.quiet,
                onPressed: enabled
                    ? () => controller.dismiss(kind, group)
                    : null,
              ),
              KoraButton(
                label: l10n.identicalApply,
                onPressed: enabled && keepers.isNotEmpty
                    ? () => controller.resolve(kind, group)
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MemberRow extends StatelessWidget {
  const new({
    required this.member,
    required this.keep,
    required this.bestShot,
    required this.onTap,
  });

  final GroupMember member;
  final bool keep;
  final bool bestShot;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final item = member.item;
    final date = MaterialLocalizations.of(context)
        .formatMediumDate(item.capturedAt.toLocal());
    return Semantics(
      hint: l10n.identicalMemberHint,
      child: KoraListItem(
        icon: keep ? Icons.check_circle_rounded : Icons.delete_rounded,
        title: l10n.reviewCardLabel(l10n.kindTitle(item.kind), date),
        subtitle: l10n.itemSize(item.byteSize),
        hue: keep ? KoraHue.lagoon : KoraHue.rose,
        below: Wrap(
          spacing: context.kora.spacing.xs,
          runSpacing: context.kora.spacing.xs,
          children: [
            if (bestShot)
              KoraBadge(label: l10n.bestShotLabel, icon: Icons.star_outline),
            KoraBadge(
              label: keep ? l10n.identicalKeep : l10n.identicalRemove,
              tone: keep ? KoraBadgeTone.success : KoraBadgeTone.danger,
            ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
