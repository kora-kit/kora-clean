import 'package:brick_clean/app/router.dart';
import 'package:brick_clean/features/library_access/domain/library_status.dart';
import 'package:brick_clean/features/library_access/presentation/library_controller.dart';
import 'package:brick_clean/features/review/presentation/review_queue_list.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AccessExplainer extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return BrickEmptyState(
      icon: Icons.photo_library_outlined,
      title: l10n.accessExplainerTitle,
      message: l10n.accessExplainerMessage,
      action: BrickButton(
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
    return BrickEmptyState(
      icon: Icons.no_photography_outlined,
      title: l10n.accessDeniedTitle,
      message: l10n.accessDeniedMessage,
      action: Wrap(
        alignment: WrapAlignment.center,
        spacing: context.brick.spacing.sm,
        runSpacing: context.brick.spacing.sm,
        children: [
          BrickButton(
            label: l10n.accessOpenSettings,
            onPressed: controller.openSettings,
          ),
          BrickButton(
            label: l10n.accessAskAgain,
            variant: BrickButtonVariant.secondary,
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
    return BrickEmptyState(
      icon: Icons.no_photography_outlined,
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
    return BrickStatusBanner(
      icon: Icons.photo_size_select_actual_outlined,
      message: l10n.accessPartialMessage,
      action: BrickButton(
        label: l10n.accessChangeSelection,
        variant: BrickButtonVariant.quiet,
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
    return ListView(
      children: [
        BrickListItem(
          icon: Icons.photo_outlined,
          title: l10n.libraryPhotos(status.availablePhotos),
        ),
        BrickListItem(
          icon: Icons.videocam_outlined,
          title: l10n.libraryVideos(status.availableVideos),
        ),
        const ReviewQueueList(),
        BrickListItem(
          icon: Icons.auto_awesome_outlined,
          title: l10n.easyWinsTitle,
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push(AppRoutes.suggestions),
        ),
        BrickListItem(
          icon: Icons.insights_outlined,
          title: l10n.statsEntry,
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push(AppRoutes.stats),
        ),
      ],
    );
  }
}
