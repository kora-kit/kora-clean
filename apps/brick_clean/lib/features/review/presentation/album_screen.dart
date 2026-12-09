import 'package:brick_clean/app/review_route.dart';
import 'package:brick_clean/features/review/data/review_providers.dart';
import 'package:brick_clean/features/review/domain/album_source.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AlbumScreen extends ConsumerWidget {
  const new({required this.filter, super.key});

  final MediaFilter filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final albums = ref.watch(albumsProvider);
    return BrickScaffold(
      title: l10n.albumsTitle,
      body: BrickAsyncView<List<AlbumSummary>>(
        state: switch (albums) {
          AsyncData(:final value) => BrickLoaded(value),
          AsyncError(:final error) => BrickLoadFailed(error),
          AsyncLoading() => const BrickLoading(),
        },
        isEmpty: (value) => value.isEmpty,
        data: (_, value) => ListView(
          children: [
            for (final album in value)
              _AlbumEntry(album: album, filter: filter),
          ],
        ),
        empty: (_) => BrickEmptyState(
          icon: Icons.photo_album_outlined,
          title: l10n.albumsEmptyTitle,
          message: l10n.albumsEmptyMessage,
        ),
        error: (_, _) => BrickEmptyState(
          icon: Icons.error_outline,
          title: l10n.albumsFailure,
          action: BrickButton(
            label: l10n.reviewRetry,
            variant: BrickButtonVariant.secondary,
            onPressed: () => ref.invalidate(albumsProvider),
          ),
        ),
      ),
    );
  }
}

class _AlbumEntry extends StatelessWidget {
  const new({required this.album, required this.filter});

  final AlbumSummary album;
  final MediaFilter filter;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: context.brick.spacing.sm),
      child: BrickCardItem(
        icon: Icons.photo_album_rounded,
        hue: BrickHue.slate,
        title: album.name,
        subtitle: l10n.albumCount(album.count),
        onTap: () => context.push(
          ReviewRoute.encode(
            ReviewTarget(
              queue: ReviewQueue.album(albumId: album.albumId),
              filter: filter,
            ),
          ),
        ),
      ),
    );
  }
}
