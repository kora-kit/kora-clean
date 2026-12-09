import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/app/review_route.dart';
import 'package:brick_clean/features/review/data/review_providers.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/presentation/review_text.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MonthList extends ConsumerWidget {
  const new({required this.filter, super.key});

  final MediaFilter filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final months = switch (ref.watch(monthCountsProvider(filter))) {
      AsyncData(value: Ok(:final value)) => value,
      _ => null,
    };
    if (months == null || months.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BrickSectionHeader(title: l10n.monthsTitle),
        for (final month in months) ...[
          BrickCardItem(
            icon: Icons.calendar_month_rounded,
            hue: BrickHue.violet,
            title: l10n.queueTitle(
              ReviewQueue.month(year: month.year, month: month.month),
            ),
            subtitle: l10n.monthLeft(month.left),
            onTap: month.left == 0
                ? null
                : () => context.push(
                    ReviewRoute.encode(
                      ReviewTarget(
                        queue: ReviewQueue.month(
                          year: month.year,
                          month: month.month,
                        ),
                        filter: filter,
                      ),
                    ),
                  ),
          ),
          SizedBox(height: context.brick.spacing.sm),
        ],
      ],
    );
  }
}
