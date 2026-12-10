import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kora_clean/app/result.dart';
import 'package:kora_clean/features/insights/domain/export_saver.dart';
import 'package:kora_clean/features/insights/presentation/insights_controllers.dart';
import 'package:kora_clean/features/insights/presentation/insights_text.dart';
import 'package:kora_clean/l10n/app_localizations.dart';
import 'package:kora_ui/kora_ui.dart';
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
        KoraSectionHeader(title: l10n.exportTitle, detail: l10n.exportExplain),
        if (outcome != null)
          KoraStatusBanner(
            message: switch (outcome) {
              Ok(:final value) => l10n.saveOutcome(value),
              Err(:final failure) => l10n.insightsFailure(failure),
            },
            tone: switch (outcome) {
              Ok(value: SaveOutcome.saved) => KoraTone.success,
              Ok(value: SaveOutcome.cancelled) => KoraTone.neutral,
              _ => KoraTone.danger,
            },
          ),
        KoraButton(
          label: l10n.exportAction,
          icon: Icons.save_alt,
          variant: KoraButtonVariant.secondary,
          onPressed: controller.export,
        ),
      ],
    );
  }
}
