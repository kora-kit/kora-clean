import 'package:brick_clean/app/clock.dart';
import 'package:brick_clean/app/review_route.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/presentation/month_list.dart';
import 'package:brick_clean/features/review/presentation/queue_look.dart';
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
    final spacing = context.brick.spacing;
    final filter = ref.watch(reviewFilterChoiceProvider);
    final queues = ref.watch(reviewQueuesProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BrickSectionHeader(
          title: l10n.reviewQueuesTitle,
          detail: l10n.homeReviewDetail,
        ),
        Wrap(
          spacing: spacing.sm,
          runSpacing: spacing.sm,
          children: [
            for (final value in MediaFilter.values)
              BrickChip(
                label: l10n.filterTitle(value),
                selected: value == filter,
                onTap: () =>
                    ref.read(reviewFilterChoiceProvider.notifier).filter =
                        value,
              ),
          ],
        ),
        SizedBox(height: spacing.md),
        _QueueGrid(
          children: [
            for (final queue in queues)
              _QueueTile(
                icon: queue.icon,
                hue: queue.hue,
                title: l10n.queueTitle(queue),
                onTap: () => context.push(
                  ReviewRoute.encode(
                    ReviewTarget(queue: queue, filter: filter),
                  ),
                ),
              ),
            _QueueTile(
              icon: Icons.photo_album_rounded,
              hue: BrickHue.slate,
              title: l10n.queueAlbumsEntry,
              onTap: () => context.push(AlbumRoutes.albums(filter)),
            ),
          ],
        ),
        MonthList(filter: filter),
      ],
    );
  }
}

class _QueueGrid extends StatelessWidget {
  const new({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final spacing = context.brick.spacing;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = (constraints.maxWidth - spacing.sm) / 2;
        return Wrap(
          spacing: spacing.sm,
          runSpacing: spacing.sm,
          children: [
            for (final child in children) SizedBox(width: width, child: child),
          ],
        );
      },
    );
  }
}

class _QueueTile extends StatelessWidget {
  const new({
    required this.icon,
    required this.hue,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final BrickHue hue;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.brick;
    return BrickCard(
      onTap: onTap,
      semanticLabel: title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BrickIconTile(icon: icon, hue: hue),
          SizedBox(height: tokens.spacing.md),
          ExcludeSemantics(
            child: Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: tokens.typography.heading.copyWith(
                color: tokens.colors.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
