import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:material_ui/material_ui.dart';

extension QueueLook on ReviewQueue {
  IconData get icon => switch (this) {
    NewestQueue() => Icons.south_rounded,
    OldestQueue() => Icons.north_rounded,
    LargestQueue() => Icons.sd_storage_rounded,
    MonthQueue() => Icons.calendar_month_rounded,
    ScreenCaptureQueue() => Icons.screenshot_rounded,
    LargeVideoQueue() => Icons.video_file_rounded,
    IdenticalQueue() => Icons.file_copy_rounded,
    ThisDayQueue() => Icons.today_rounded,
    AlbumQueue() => Icons.photo_album_rounded,
    SetAsideQueue() => Icons.schedule_rounded,
    LookAlikeQueue() => Icons.burst_mode_rounded,
    ScreenLookAlikeQueue() => Icons.screenshot_monitor_rounded,
    VideoLookAlikeQueue() => Icons.video_library_rounded,
    SoftShotQueue() => Icons.blur_on_rounded,
  };

  BrickHue get hue => switch (this) {
    NewestQueue() => BrickHue.accent,
    OldestQueue() => BrickHue.cobalt,
    LargestQueue() => BrickHue.ember,
    MonthQueue() || ThisDayQueue() => BrickHue.violet,
    ScreenCaptureQueue() || ScreenLookAlikeQueue() => BrickHue.amber,
    LargeVideoQueue() || VideoLookAlikeQueue() => BrickHue.rose,
    IdenticalQueue() || LookAlikeQueue() || SoftShotQueue() => BrickHue.cobalt,
    AlbumQueue() || SetAsideQueue() => BrickHue.slate,
  };
}
