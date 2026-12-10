import 'package:go_router/go_router.dart';
import 'package:kora_clean/app/review_route.dart';
import 'package:kora_clean/features/easy_wins/domain/scan.dart';
import 'package:kora_clean/features/easy_wins/presentation/easy_wins_text.dart';
import 'package:kora_clean/features/easy_wins/presentation/easy_wins_view.dart';
import 'package:kora_clean/l10n/app_localizations.dart';
import 'package:kora_ui/kora_ui.dart';
import 'package:material_ui/material_ui.dart';

class TrayAddedBanner extends StatelessWidget {
  const new({required this.sessionId, super.key});

  final String sessionId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return KoraStatusBanner(
      message: l10n.identicalAdded,
      tone: KoraTone.success,
      icon: Icons.check_circle_outline,
      action: KoraButton(
        label: l10n.identicalOpenTray,
        variant: KoraButtonVariant.quiet,
        onPressed: () => context.push(ReviewRoute.tray(sessionId)),
      ),
    );
  }
}

class ScanProgressView extends StatelessWidget {
  const new({
    required this.kind,
    required this.view,
    required this.onStop,
    super.key,
  });

  final SuggestionKind kind;
  final EasyWinsView view;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final progress = view.progress;
    final total = progress?.total ?? 0;
    return KoraProgress(
      label: l10n.suggestionScanning(kind),
      value: progress == null || total == 0 ? null : progress.finished / total,
      detail: progress == null
          ? null
          : l10n.identicalProgress(progress.finished, total),
      cancelLabel: l10n.identicalStop,
      onCancel: onStop,
    );
  }
}
