import 'package:freezed_annotation/freezed_annotation.dart';

part 'library_status.freezed.dart';

@freezed
abstract class LibraryStatus with _$LibraryStatus {
  const factory({
    required int generation,
    required bool syncComplete,
    required int availablePhotos,
    required int availableVideos,
  }) = _LibraryStatus;
}

@freezed
abstract class SyncCounts with _$SyncCounts {
  const factory({
    required int added,
    required int changed,
    required int unavailable,
  }) = _SyncCounts;
}
