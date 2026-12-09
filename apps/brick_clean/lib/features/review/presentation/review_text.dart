import 'package:brick_clean/features/library_access/domain/library_item.dart';
import 'package:brick_clean/features/review/domain/review_failure.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/domain/review_snapshot.dart';
import 'package:brick_clean/l10n/app_localizations.dart';

extension ReviewText on AppLocalizations {
  static const _kilo = 1000;

  String reviewFailure(ReviewFailure failure) => switch (failure) {
    ReviewLocked() => reviewFailureLocked,
    ReviewNewerData() => reviewFailureNewerData,
    ReviewEmptyQueue() => reviewEmptyQueueMessage,
    ReviewSessionGone() => reviewFailureSessionGone,
    ReviewItemLocked() => reviewFailureItemLocked,
    ReviewItemUnavailable() => reviewFailureItemUnavailable,
    ReviewNothingToUndo() => reviewFailureNothingToUndo,
    ReviewEmptyTray() => reviewFailureEmptyTray,
    ReviewBatchPending() => reviewFailureBatchPending,
    ReviewAlbumGone() => reviewFailureAlbumGone,
    ReviewTooManyItems() => reviewFailureTooManyItems,
    ReviewItemsLocked(:final count) => reviewFailureItemsLocked(count),
    ReviewUnexpected(:final code) => reviewFailureUnexpected(code),
  };

  String queueTitle(ReviewQueue queue) => switch (queue) {
    NewestQueue() => queueNewest,
    OldestQueue() => queueOldest,
    LargestQueue() => queueLargest,
    MonthQueue(:final year, :final month) => queueMonth(DateTime(year, month)),
    ScreenCaptureQueue() => queueScreenCaptures,
    LargeVideoQueue() => queueLargeVideos,
    IdenticalQueue() => queueIdentical,
    ThisDayQueue() => queueThisDay,
    AlbumQueue() => queueAlbum,
    SetAsideQueue() => queueSetAside,
    LookAlikeQueue() => queueLookAlike,
    ScreenLookAlikeQueue() => queueScreenLookAlike,
    VideoLookAlikeQueue() => queueVideoLookAlike,
    SoftShotQueue() => queueSoftShots,
  };

  String filterTitle(MediaFilter filter) => switch (filter) {
    MediaFilter.all => filterAll,
    MediaFilter.photos => filterPhotos,
    MediaFilter.videos => filterVideos,
  };

  String kindTitle(MediaKind kind) => switch (kind) {
    MediaKind.photo => kindPhoto,
    MediaKind.video => kindVideo,
  };

  String bytes(int value) {
    if (value >= _kilo * _kilo * _kilo) {
      return sizeGigabytes(value / (_kilo * _kilo * _kilo));
    }
    if (value >= _kilo * _kilo) return sizeMegabytes(value / (_kilo * _kilo));
    return sizeKilobytes(value / _kilo);
  }

  String itemSize(int? value) => value == null ? sizeUnknown : bytes(value);

  String knownSize(int knownBytes, int unknownCount) {
    if (unknownCount == 0) return bytes(knownBytes);
    if (knownBytes == 0) return sizeUnknown;
    return sizeAtLeast(bytes(knownBytes));
  }

  String traySize(TraySummary tray) =>
      knownSize(tray.knownBytes, tray.unknownSizeCount);
}
