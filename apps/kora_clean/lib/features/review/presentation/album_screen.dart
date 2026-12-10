import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kora_clean/app/review_route.dart';
import 'package:kora_clean/features/review/data/review_providers.dart';
import 'package:kora_clean/features/review/domain/album_source.dart';
import 'package:kora_clean/features/review/domain/review_queue.dart';
import 'package:kora_clean/l10n/app_localizations.dart';
import 'package:kora_ui/kora_ui.dart';
import 'package:material_ui/material_ui.dart';

class AlbumScreen extends ConsumerWidget {
  const new({required this.filter, super.key});

  final MediaFilter filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final albums = ref.watch(albumsProvider);
    return KoraScaffold(
      title: l10n.albumsTitle,
      body: KoraAsyncView<List<AlbumSummary>>(
        state: switch (albums) {
          AsyncData(:final value) => KoraLoaded(value),
          AsyncError(:final error) => KoraLoadFailed(error),
          AsyncLoading() => const KoraLoading(),
        },
        isEmpty: (value) => value.isEmpty,
        data: (_, value) => ListView(
          children: [
            for (final album in value)
              _AlbumEntry(album: album, filter: filter),
          ],
        ),
        empty: (_) => KoraEmptyState(
          icon: Icons.photo_album_outlined,
          title: l10n.albumsEmptyTitle,
          message: l10n.albumsEmptyMessage,
        ),
        error: (_, _) => KoraEmptyState(
          icon: Icons.error_outline,
          title: l10n.albumsFailure,
          action: KoraButton(
            label: l10n.reviewRetry,
            variant: KoraButtonVariant.secondary,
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
      padding: EdgeInsets.only(bottom: context.kora.spacing.sm),
      child: KoraCardItem(
        icon: Icons.photo_album_rounded,
        hue: KoraHue.slate,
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
