import 'package:brick_clean/features/convert/domain/conversion.dart';
import 'package:brick_clean/features/convert/presentation/conversion_controller.dart';
import 'package:brick_clean/features/convert/presentation/convert_text.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showConvertSheet(
  BuildContext context,
  ConversionTarget target,
) async {
  final l10n = AppLocalizations.of(context);
  await BrickBottomSheet.show<void>(
    context: context,
    title: l10n.convertTitle(target.kind),
    dismissible: false,
    builder: (context) => ConvertSheet(target: target),
  );
}

class ConvertSheet extends ConsumerWidget {
  const new({required this.target, super.key});

  final ConversionTarget target;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final view = ref.watch(conversionControllerProvider(target));
    final controller = ref.read(conversionControllerProvider(target).notifier);
    final close = Navigator.of(context).pop;
    return switch (view.phase) {
      ConversionPhase.planning => BrickProgress(label: l10n.convertPlanning),
      ConversionPhase.ready => _Ready(
        plan: view.plan!,
        onStart: controller.start,
        onClose: close,
      ),
      ConversionPhase.converting => BrickProgress(
        label: l10n.convertRunning,
        value: view.progress,
        cancelLabel: l10n.convertCancel,
        onCancel: controller.cancel,
      ),
      ConversionPhase.done => _Done(
        view: view,
        onProtect: controller.protectNewItem,
        onClose: close,
      ),
      ConversionPhase.failed => _Closing(
        message: l10n.conversionFailure(view.failure),
        tone: BrickTone.warning,
        icon: Icons.info_outline,
        onClose: close,
      ),
    };
  }
}

class _Ready extends StatelessWidget {
  const new({required this.plan, required this.onStart, required this.onClose});

  final ConversionPlan plan;
  final VoidCallback onStart;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final gap = context.brick.spacing.sm;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BrickListItem(
          icon: Icons.compress_outlined,
          title: l10n.convertEstimate(plan),
        ),
        BrickListItem(icon: Icons.delete_outline, title: l10n.convertTrashNote),
        BrickListItem(
          icon: Icons.info_outline,
          title: l10n.convertMetadataNote(plan.kind),
        ),
        SizedBox(height: gap),
        BrickButton(label: l10n.convertStart(plan.kind), onPressed: onStart),
        SizedBox(height: gap),
        BrickButton(
          label: l10n.convertNotNow,
          variant: BrickButtonVariant.quiet,
          onPressed: onClose,
        ),
      ],
    );
  }
}

class _Done extends StatelessWidget {
  const new({
    required this.view,
    required this.onProtect,
    required this.onClose,
  });

  final ConversionView view;
  final VoidCallback onProtect;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final gap = context.brick.spacing.sm;
    final protection = view.protection;
    final failure = view.failure;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BrickStatusBanner(
          message: l10n.convertDone,
          tone: BrickTone.success,
          icon: Icons.check_circle_outline,
        ),
        SizedBox(height: gap),
        if (protection != null)
          BrickListItem(
            icon: Icons.shield_outlined,
            title: l10n.convertProtection(protection),
          )
        else ...[
          if (failure != null)
            BrickListItem(
              icon: Icons.info_outline,
              title: l10n.convertProtectFailed,
            ),
          BrickButton(
            label: l10n.convertProtect,
            variant: BrickButtonVariant.secondary,
            loading: view.protecting,
            onPressed: onProtect,
          ),
        ],
        SizedBox(height: gap),
        BrickButton(label: l10n.convertClose, onPressed: onClose),
      ],
    );
  }
}

class _Closing extends StatelessWidget {
  const new({
    required this.message,
    required this.tone,
    required this.icon,
    required this.onClose,
  });

  final String message;
  final BrickTone tone;
  final IconData icon;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BrickStatusBanner(message: message, tone: tone, icon: icon),
        SizedBox(height: context.brick.spacing.sm),
        BrickButton(label: l10n.convertClose, onPressed: onClose),
      ],
    );
  }
}
