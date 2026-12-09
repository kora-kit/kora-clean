import 'package:brick_clean/features/review/domain/review_queue.dart';

abstract final class ReviewRoute {
  static const _month = 'month-';
  static const _screenCaptures = 'screen-captures';
  static const _largeVideos = 'large-videos';
  static const _identical = 'identical';

  static String encode(ReviewTarget target) {
    final queue = switch (target.queue) {
      NewestQueue() => 'newest',
      OldestQueue() => 'oldest',
      LargestQueue() => 'largest',
      MonthQueue(:final year, :final month) => '$_month$year-$month',
      ScreenCaptureQueue() => _screenCaptures,
      LargeVideoQueue() => _largeVideos,
      IdenticalQueue() => _identical,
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
      final String text when text.startsWith(_month) => _monthOf(
        text.substring(_month.length),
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

  static String tray(String sessionId) => '/tray/$sessionId';
}
