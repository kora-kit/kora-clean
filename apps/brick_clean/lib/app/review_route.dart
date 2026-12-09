import 'dart:convert';

import 'package:brick_clean/features/review/domain/review_queue.dart';

abstract final class ReviewRoute {
  static const _month = 'month-';
  static const _screenCaptures = 'screen-captures';
  static const _largeVideos = 'large-videos';
  static const _identical = 'identical';
  static const _setAside = 'set-aside';
  static const _lookAlike = 'look-alike';
  static const _screenLookAlike = 'screen-look-alike';
  static const _videoLookAlike = 'video-look-alike';
  static const _softShots = 'soft-shots';
  static const _thisDay = 'this-day_';
  static const _album = 'album_';

  static String encode(ReviewTarget target) {
    final queue = switch (target.queue) {
      NewestQueue() => 'newest',
      OldestQueue() => 'oldest',
      LargestQueue() => 'largest',
      MonthQueue(:final year, :final month) => '$_month$year-$month',
      ScreenCaptureQueue() => _screenCaptures,
      LargeVideoQueue() => _largeVideos,
      IdenticalQueue() => _identical,
      SetAsideQueue() => _setAside,
      LookAlikeQueue() => _lookAlike,
      ScreenLookAlikeQueue() => _screenLookAlike,
      VideoLookAlikeQueue() => _videoLookAlike,
      SoftShotQueue() => _softShots,
      ThisDayQueue(
        :final year,
        :final month,
        :final day,
        :final offsetMinutes,
      ) =>
        '$_thisDay${year}_${month}_${day}_$offsetMinutes',
      AlbumQueue(:final albumId) =>
        '$_album${base64Url.encode(utf8.encode(albumId))}',
    };
    return '/review/$queue/${target.filter.name}';
  }

  static ReviewTarget? decode(String? queue, String? filter) {
    final media = MediaFilter.values.asNameMap()[filter];
    final parsed = switch (queue) {
      'newest' => const ReviewQueue.newest(),
      'oldest' => const ReviewQueue.oldest(),
      'largest' => const ReviewQueue.largest(),
      _screenCaptures => const ReviewQueue.screenCaptures(),
      _largeVideos => const ReviewQueue.largeVideos(),
      _identical => const ReviewQueue.identical(),
      _setAside => const ReviewQueue.setAside(),
      _lookAlike => const ReviewQueue.lookAlike(),
      _screenLookAlike => const ReviewQueue.screenLookAlike(),
      _videoLookAlike => const ReviewQueue.videoLookAlike(),
      _softShots => const ReviewQueue.softShots(),
      final String text when text.startsWith(_month) => _monthOf(
        text.substring(_month.length),
      ),
      final String text when text.startsWith(_thisDay) => _thisDayOf(
        text.substring(_thisDay.length),
      ),
      final String text when text.startsWith(_album) => _albumOf(
        text.substring(_album.length),
      ),
      _ => null,
    };
    if (media == null || parsed == null) return null;
    return ReviewTarget(queue: parsed, filter: media);
  }

  static ReviewQueue? _monthOf(String text) {
    final parts = text.split('-');
    if (parts.length != 2) return null;
    final year = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    if (year == null || month == null || month < 1 || month > 12) return null;
    return ReviewQueue.month(year: year, month: month);
  }

  static ReviewQueue? _thisDayOf(String text) {
    final parts = text.split('_').map(int.tryParse).toList();
    if (parts.length != 4 || parts.contains(null)) return null;
    final [year!, month!, day!, offset!] = parts;
    if (month < 1 || month > 12 || day < 1 || day > 31) return null;
    return ReviewQueue.thisDay(
      year: year,
      month: month,
      day: day,
      offsetMinutes: offset,
    );
  }

  static ReviewQueue? _albumOf(String text) {
    try {
      final id = utf8.decode(base64Url.decode(text));
      return id.isEmpty ? null : ReviewQueue.album(albumId: id);
    } on FormatException {
      return null;
    }
  }

  static String tray(String sessionId) => '/tray/$sessionId';
}

abstract final class AlbumRoutes {
  static const path = '/albums/:filter';

  static String albums(MediaFilter filter) => '/albums/${filter.name}';

  static MediaFilter filterOf(String? name) =>
      MediaFilter.values.asNameMap()[name] ?? MediaFilter.all;
}
