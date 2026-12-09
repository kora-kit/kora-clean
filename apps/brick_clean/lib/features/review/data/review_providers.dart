import 'dart:typed_data';

import 'package:brick_clean/app/clock.dart';
import 'package:brick_clean/app/engine_providers.dart';
import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/insights/data/insights_providers.dart';
import 'package:brick_clean/features/review/data/bridge_review_repository.dart';
import 'package:brick_clean/features/review/data/photo_manager_albums.dart';
import 'package:brick_clean/features/review/data/photo_manager_remover.dart';
import 'package:brick_clean/features/review/domain/album_source.dart';
import 'package:brick_clean/features/review/domain/media_remover.dart';
import 'package:brick_clean/features/review/domain/review_failure.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/domain/review_repository.dart';
import 'package:brick_clean/features/review/domain/review_snapshot.dart';
import 'package:brick_clean/features/review/domain/tray_committer.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'review_providers.g.dart';

@Riverpod(keepAlive: true)
ReviewRepository reviewRepository(Ref ref) =>
    BridgeReviewRepository(() => ref.read(cleanEngineProvider.future));

@Riverpod(keepAlive: true)
MediaRemover mediaRemover(Ref ref) => const PhotoManagerRemover();

@Riverpod(keepAlive: true)
AlbumSource albumSource(Ref ref) => const PhotoManagerAlbums();

@riverpod
Future<List<AlbumSummary>> albums(Ref ref) =>
    ref.watch(albumSourceProvider).albums();

@riverpod
Future<Result<List<MonthCount>, ReviewFailure>> monthCounts(
  Ref ref,
  MediaFilter filter,
) => ref
    .watch(reviewRepositoryProvider)
    .months(
      filter,
      offsetMinutes: ref.watch(clockProvider)().timeZoneOffset.inMinutes,
    );

@Riverpod(keepAlive: true)
ThumbnailSource thumbnailSource(Ref ref) => const PhotoManagerThumbnails();

@Riverpod(keepAlive: true)
TrayCommitter trayCommitter(Ref ref) => TrayCommitter(
  ref.watch(reviewRepositoryProvider),
  ref.watch(mediaRemoverProvider),
  onSettled: () => ref.read(homeWidgetSyncProvider).refresh(),
);

@riverpod
Future<Uint8List?> thumbnail(Ref ref, String platformId) =>
    ref.watch(thumbnailSourceProvider).thumbnail(platformId);
