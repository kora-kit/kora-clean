import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kora_clean/app/router.dart';
import 'package:kora_clean/features/library_access/domain/library_status.dart';
import 'package:kora_clean/features/library_access/presentation/home_hero.dart';
import 'package:kora_clean/features/library_access/presentation/library_controller.dart';
import 'package:kora_clean/features/review/presentation/review_queue_list.dart';
import 'package:kora_clean/l10n/app_localizations.dart';
import 'package:kora_ui/kora_ui.dart';
import 'package:material_ui/material_ui.dart';

class AccessExplainer extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return KoraEmptyState(
      icon: Icons.photo_library_outlined,
      title: l10n.accessExplainerTitle,
      message: l10n.accessExplainerMessage,
      action: KoraButton(
        label: l10n.accessContinue,
        onPressed: () =>
            ref.read(libraryControllerProvider.notifier).requestAccess(),
      ),
    );
  }
}

class AccessDenied extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(libraryControllerProvider.notifier);
    return KoraEmptyState(
      icon: Icons.hide_image_outlined,
      title: l10n.accessDeniedTitle,
      message: l10n.accessDeniedMessage,
      action: Wrap(
        alignment: WrapAlignment.center,
        spacing: context.kora.spacing.sm,
        runSpacing: context.kora.spacing.sm,
        children: [
          KoraButton(
            label: l10n.accessOpenSettings,
            onPressed: controller.openSettings,
          ),
          KoraButton(
            label: l10n.accessAskAgain,
            variant: KoraButtonVariant.secondary,
            onPressed: controller.requestAccess,
          ),
        ],
      ),
    );
  }
}

class AccessRestricted extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return KoraEmptyState(
      icon: Icons.hide_image_outlined,
      title: l10n.accessRestrictedTitle,
      message: l10n.accessRestrictedMessage,
    );
  }
}

class PartialAccessBanner extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return KoraStatusBanner(
      icon: Icons.photo_size_select_actual_outlined,
      message: l10n.accessPartialMessage,
      action: KoraButton(
        label: l10n.accessChangeSelection,
        variant: KoraButtonVariant.quiet,
        onPressed: () =>
            ref.read(libraryControllerProvider.notifier).changeSelection(),
      ),
    );
  }
}

class LibrarySummary extends StatelessWidget {
  const new({required this.status, super.key});

  final LibraryStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final spacing = context.kora.spacing;
    return ListView(
      padding: EdgeInsets.only(bottom: spacing.xl),
      children: [
        SizedBox(height: spacing.sm),
        const HomeHero(),
        SizedBox(height: spacing.sm),
        Row(
          children: [
            Expanded(
              child: _CountCard(
                icon: Icons.photo_rounded,
                hue: KoraHue.cobalt,
                label: l10n.libraryPhotos(status.availablePhotos),
              ),
            ),
            SizedBox(width: spacing.sm),
            Expanded(
              child: _CountCard(
                icon: Icons.videocam_rounded,
                hue: KoraHue.rose,
                label: l10n.libraryVideos(status.availableVideos),
              ),
            ),
          ],
        ),
        KoraSectionHeader(title: l10n.homeToolsTitle),
        KoraCardItem(
          icon: Icons.auto_awesome_rounded,
          hue: KoraHue.amber,
          title: l10n.easyWinsTitle,
          subtitle: l10n.homeQuickWinsDetail,
          onTap: () => context.push(AppRoutes.suggestions),
        ),
        SizedBox(height: spacing.sm),
        KoraCardItem(
          icon: Icons.insights_rounded,
          hue: KoraHue.violet,
          title: l10n.statsEntry,
          subtitle: l10n.homeInsightsDetail,
          onTap: () => context.push(AppRoutes.stats),
        ),
        const ReviewQueueList(),
      ],
    );
  }
}

class _CountCard extends StatelessWidget {
  const new({required this.icon, required this.hue, required this.label});

  final IconData icon;
  final KoraHue hue;
  final String label;

  @override
  Widget build(BuildContext context) {
    final tokens = context.kora;
    return KoraCard(
      child: Row(
        children: [
          KoraIconTile(icon: icon, hue: hue, soft: true),
          SizedBox(width: tokens.spacing.sm),
          Expanded(
            child: Text(
              label,
              style: tokens.typography.label.copyWith(
                color: tokens.colors.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
