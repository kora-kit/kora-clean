import 'package:freezed_annotation/freezed_annotation.dart';

part 'review_queue.freezed.dart';

enum MediaFilter { all, photos, videos }

@freezed
sealed class ReviewQueue with _$ReviewQueue {
  const factory newest() = NewestQueue;
  const factory oldest() = OldestQueue;
  const factory largest() = LargestQueue;
  const factory month({required int year, required int month}) = MonthQueue;
  const factory screenCaptures() = ScreenCaptureQueue;
  const factory largeVideos() = LargeVideoQueue;
  const factory identical() = IdenticalQueue;
  const factory thisDay({
    required int year,
    required int month,
    required int day,
    required int offsetMinutes,
  }) = ThisDayQueue;
  const factory album({required String albumId}) = AlbumQueue;
  const factory setAside() = SetAsideQueue;
  const factory lookAlike() = LookAlikeQueue;
  const factory screenLookAlike() = ScreenLookAlikeQueue;
  const factory videoLookAlike() = VideoLookAlikeQueue;
  const factory softShots() = SoftShotQueue;
}

@freezed
abstract class ReviewTarget with _$ReviewTarget {
  const factory({required ReviewQueue queue, required MediaFilter filter}) =
      _ReviewTarget;
}
