import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kora_clean/features/burst/domain/burst.dart';
import 'package:kora_clean/features/review/data/review_providers.dart';
import 'package:kora_clean/l10n/app_localizations.dart';
import 'package:kora_ui/kora_ui.dart';
import 'package:material_ui/material_ui.dart';

class BurstFrameTile extends ConsumerWidget {
  const new({
    required this.frame,
    required this.remove,
    required this.bestShot,
    super.key,
  });

  final BurstChoice frame;
  final bool remove;
  final bool bestShot;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final thumbnail = ref.watch(thumbnailProvider(frame.item.platformId)).value;
    return KoraMediaTile(
      placeholderIcon: Icons.photo_outlined,
      image: thumbnail == null ? null : MemoryImage(thumbnail),
      badges: [
        KoraBadge(
          label: remove ? l10n.burstRemove : l10n.burstKeep,
          icon: remove ? Icons.delete_outline : Icons.check,
          tone: remove ? KoraBadgeTone.danger : KoraBadgeTone.success,
        ),
        if (bestShot)
          KoraBadge(
            label: l10n.burstBestShot,
            icon: Icons.star_outline,
            tone: KoraBadgeTone.info,
          ),
        if (frame.userPicked)
          KoraBadge(label: l10n.burstUserPicked, icon: Icons.push_pin_outlined),
      ],
    );
  }
}
