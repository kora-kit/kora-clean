import 'package:brick_clean/app/clock.dart';
import 'package:brick_clean/app/review_route.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/presentation/month_list.dart';
import 'package:brick_clean/features/review/presentation/review_text.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'review_queue_list.g.dart';

@riverpod
class ReviewFilterChoice extends _$ReviewFilterChoice {
  @override
  MediaFilter build() => MediaFilter.all;

  MediaFilter get filter => state;

  set filter(MediaFilter value) => state = value;
}

@riverpod
List<ReviewQueue> reviewQueues(Ref ref) {
  final now = ref.watch(clockProvider)();
  return [
    const ReviewQueue.newest(),
    const ReviewQueue.oldest(),
    const ReviewQueue.largest(),
    ReviewQueue.thisDay(
      year: now.year,
      month: now.month,
      day: now.day,
      offsetMinutes: now.timeZoneOffset.inMinutes,
    ),
    const ReviewQueue.setAside(),
  ];
}

class ReviewQueueList extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final filter = ref.watch(reviewFilterChoiceProvider);
    final queues = ref.watch(reviewQueuesProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BrickListItem(title: l10n.reviewQueuesTitle),
        BrickSegmentedChoice<MediaFilter>(
          selected: filter,
          onChanged: (value) =>
              ref.read(reviewFilterChoiceProvider.notifier).filter = value,
          segments: [
            for (final value in MediaFilter.values)
              BrickSegment(value: value, label: l10n.filterTitle(value)),
          ],
        ),
        for (final queue in queues)
          BrickListItem(
            icon: switch (queue) {
              NewestQueue() => Icons.arrow_downward,
              OldestQueue() => Icons.arrow_upward,
              LargestQueue() => Icons.sd_storage_outlined,
              MonthQueue() => Icons.calendar_month_outlined,
              ScreenCaptureQueue() => Icons.screenshot_outlined,
              LargeVideoQueue() => Icons.video_file_outlined,
              IdenticalQueue() => Icons.file_copy_outlined,
              ThisDayQueue() => Icons.today_outlined,
              AlbumQueue() => Icons.photo_album_outlined,
              SetAsideQueue() => Icons.schedule,
              LookAlikeQueue() => Icons.burst_mode_outlined,
              ScreenLookAlikeQueue() => Icons.screenshot_monitor_outlined,
              VideoLookAlikeQueue() => Icons.video_library_outlined,
              SoftShotQueue() => Icons.blur_on,
            },
            title: l10n.queueTitle(queue),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(
              ReviewRoute.encode(ReviewTarget(queue: queue, filter: filter)),
            ),
          ),
        BrickListItem(
          icon: Icons.photo_album_outlined,
          title: l10n.queueAlbumsEntry,
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push(AlbumRoutes.albums(filter)),
        ),
        MonthList(filter: filter),
      ],
    );
  }
}
