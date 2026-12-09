import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/insights/domain/export_saver.dart';
import 'package:brick_clean/features/insights/presentation/insights_controllers.dart';
import 'package:brick_clean/features/insights/presentation/insights_text.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class ExportSection extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final outcome = ref.watch(exportControllerProvider);
    final controller = ref.read(exportControllerProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BrickListItem(
          icon: Icons.download_outlined,
          title: l10n.exportTitle,
          subtitle: l10n.exportExplain,
        ),
        if (outcome != null)
          BrickStatusBanner(
            message: switch (outcome) {
              Ok(:final value) => l10n.saveOutcome(value),
              Err(:final failure) => l10n.insightsFailure(failure),
            },
            tone: switch (outcome) {
              Ok(value: SaveOutcome.saved) => BrickTone.success,
              Ok(value: SaveOutcome.cancelled) => BrickTone.neutral,
              _ => BrickTone.danger,
            },
          ),
        BrickButton(
          label: l10n.exportAction,
          icon: Icons.save_alt,
          variant: BrickButtonVariant.secondary,
          onPressed: controller.export,
        ),
      ],
    );
  }
}
