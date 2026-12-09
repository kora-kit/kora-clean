import 'package:brick_clean/app/clock.dart';
import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/library_access/domain/library_item.dart';
import 'package:brick_clean/features/review/data/memory_album_source.dart';
import 'package:brick_clean/features/review/data/memory_media_remover.dart';
import 'package:brick_clean/features/review/data/memory_review_repository.dart';
import 'package:brick_clean/features/review/data/review_providers.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:flutter_riverpod/misc.dart';

import 'convert_fixtures.dart';
import 'insights_fixtures.dart';

ReviewItem reviewItem(int index, {int? size = 1000000, bool onDevice = true}) =>
    ReviewItem(
      assetId: 'asset-$index',
      platformId: 'p$index',
      kind: index.isOdd ? MediaKind.video : MediaKind.photo,
      capturedAt: DateTime.utc(2026, 11, 2).add(Duration(days: index)),
      onDevice: onDevice,
      byteSize: size,
    );

List<ReviewItem> reviewLibrary(int count) => [
  for (var i = 0; i < count; i++)
    if (i == 2) reviewItem(i, size: null) else reviewItem(i),
];

List<Override> reviewOverrides({
  MemoryReviewRepository? repository,
  MemoryMediaRemover? remover,
  MemoryAlbumSource? albums,
  List<Override> convert = const [],
}) {
  final media = remover ?? MemoryMediaRemover();
  return [
    reviewRepositoryProvider.overrideWithValue(
      repository ?? MemoryReviewRepository(),
    ),
    mediaRemoverProvider.overrideWithValue(media),
    thumbnailSourceProvider.overrideWithValue(media),
    albumSourceProvider.overrideWithValue(albums ?? MemoryAlbumSource()),
    clockProvider.overrideWithValue(() => DateTime(2026, 12, 9)),
    ...insightsOverrides(),
    ...(convert.isEmpty ? convertOverrides() : convert),
  ];
}

Future<String> startSession(
  MemoryReviewRepository repository, {
  ReviewQueue queue = const ReviewQueue.newest(),
}) async {
  final started = await repository.start(
    ReviewTarget(queue: queue, filter: MediaFilter.all),
  );
  return switch (started) {
    Ok(:final value) => value.sessionId,
    Err(:final failure) => throw StateError('$failure'),
  };
}
