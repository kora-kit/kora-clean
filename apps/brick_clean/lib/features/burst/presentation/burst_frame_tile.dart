import 'package:brick_clean/features/burst/domain/burst.dart';
import 'package:brick_clean/features/review/data/review_providers.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
    return BrickMediaTile(
      placeholderIcon: Icons.photo_outlined,
      image: thumbnail == null ? null : MemoryImage(thumbnail),
      badges: [
        BrickBadge(
          label: remove ? l10n.burstRemove : l10n.burstKeep,
          icon: remove ? Icons.delete_outline : Icons.check,
          tone: remove ? BrickBadgeTone.danger : BrickBadgeTone.success,
        ),
        if (bestShot)
          BrickBadge(
            label: l10n.burstBestShot,
            icon: Icons.star_outline,
            tone: BrickBadgeTone.info,
          ),
        if (frame.userPicked)
          BrickBadge(
            label: l10n.burstUserPicked,
            icon: Icons.push_pin_outlined,
          ),
      ],
    );
  }
}
