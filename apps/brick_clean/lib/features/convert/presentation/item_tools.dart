import 'package:brick_clean/app/burst_route.dart';
import 'package:brick_clean/features/burst/presentation/burst_controller.dart';
import 'package:brick_clean/features/convert/data/convert_providers.dart';
import 'package:brick_clean/features/convert/domain/conversion.dart';
import 'package:brick_clean/features/convert/domain/media_tools.dart';
import 'package:brick_clean/features/convert/presentation/conversion_controller.dart';
import 'package:brick_clean/features/convert/presentation/convert_sheet.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ItemTools extends ConsumerWidget {
  const new({
    required this.sessionId,
    required this.item,
    required this.enabled,
    required this.onChanged,
    super.key,
  });

  final String sessionId;
  final ReviewItem item;
  final bool enabled;
  final Future<void> Function() onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tools = ref.watch(mediaToolsProvider).forItem(item);
    if (tools.isEmpty) return const SizedBox.shrink();
    final spacing = context.brick.spacing;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: spacing.md),
      child: Wrap(
        spacing: spacing.sm,
        runSpacing: spacing.sm,
        children: [
          for (final tool in tools)
            _ToolButton(
              tool: tool,
              onPressed: enabled ? () => _open(context, tool) : null,
            ),
        ],
      ),
    );
  }

  Future<void> _open(BuildContext context, ItemTool tool) async {
    switch (tool) {
      case ItemTool.compressVideo || ItemTool.pairedStill:
        await showConvertSheet(
          context,
          ConversionTarget(
            sessionId: sessionId,
            assetId: item.assetId,
            platformId: item.platformId,
            kind: tool == ItemTool.compressVideo
                ? ConversionKind.videoCompression
                : ConversionKind.pairedStill,
          ),
        );
      case ItemTool.burstPicker:
        await context.push<bool>(
          BurstRoutes.of(
            BurstTarget(
              sessionId: sessionId,
              assetId: item.assetId,
              platformId: item.platformId,
            ),
          ),
        );
    }
    await onChanged();
  }
}

class _ToolButton extends StatelessWidget {
  const new({required this.tool, required this.onPressed});

  final ItemTool tool;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BrickButton(
      label: switch (tool) {
        ItemTool.compressVideo => l10n.toolCompressVideo,
        ItemTool.pairedStill => l10n.toolPairedStill,
        ItemTool.burstPicker => l10n.toolBurstPicker,
      },
      icon: switch (tool) {
        ItemTool.compressVideo => Icons.compress_outlined,
        ItemTool.pairedStill => Icons.photo_outlined,
        ItemTool.burstPicker => Icons.burst_mode_outlined,
      },
      variant: BrickButtonVariant.secondary,
      onPressed: onPressed,
    );
  }
}
