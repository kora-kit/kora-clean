import 'dart:typed_data';

import 'package:brick_clean/app/engine_providers.dart';
import 'package:brick_clean/features/review/data/bridge_review_repository.dart';
import 'package:brick_clean/features/review/data/photo_manager_remover.dart';
import 'package:brick_clean/features/review/domain/media_remover.dart';
import 'package:brick_clean/features/review/domain/review_repository.dart';
import 'package:brick_clean/features/review/domain/tray_committer.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'review_providers.g.dart';

@Riverpod(keepAlive: true)
ReviewRepository reviewRepository(Ref ref) =>
    BridgeReviewRepository(() => ref.read(cleanEngineProvider.future));

@Riverpod(keepAlive: true)
MediaRemover mediaRemover(Ref ref) => const PhotoManagerRemover();

@Riverpod(keepAlive: true)
ThumbnailSource thumbnailSource(Ref ref) => const PhotoManagerThumbnails();

@Riverpod(keepAlive: true)
TrayCommitter trayCommitter(Ref ref) => TrayCommitter(
  ref.watch(reviewRepositoryProvider),
  ref.watch(mediaRemoverProvider),
);

@riverpod
Future<Uint8List?> thumbnail(Ref ref, String platformId) =>
    ref.watch(thumbnailSourceProvider).thumbnail(platformId);
