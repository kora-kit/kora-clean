import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/app/review_route.dart';
import 'package:brick_clean/features/review/domain/review_failure.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/presentation/review_controller.dart';
import 'package:brick_clean/features/review/presentation/review_deck.dart';
import 'package:brick_clean/features/review/presentation/review_grid.dart';
import 'package:brick_clean/features/review/presentation/review_grid_controller.dart';
import 'package:brick_clean/features/review/presentation/review_text.dart';
import 'package:brick_clean/features/review/presentation/review_view.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ReviewScreen extends ConsumerWidget {
  const new({required this.target, super.key});

  final ReviewTarget target;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final review = ref.watch(reviewControllerProvider(target));
    final view = switch (review) {
      AsyncData(value: Ok(:final value)) => value,
      _ => null,
    };
    final notice = view?.notice;
    final grid = ref.watch(reviewGridModeProvider(target));
    return BrickScaffold(
      title: l10n.queueTitle(target.queue),
      actions: [
        if (view != null)
          BrickButton(
            label: l10n.reviewUndo,
            icon: Icons.undo,
            variant: BrickButtonVariant.quiet,
            onPressed: view.snapshot.canUndo && !view.busy
                ? () async {
                    await ref
                        .read(reviewControllerProvider(target).notifier)
                        .undo();
                    ref.invalidate(reviewGridControllerProvider(target));
                  }
                : null,
          ),
      ],
      banner: notice == null
          ? null
          : BrickStatusBanner(
              message: l10n.reviewFailure(notice),
              tone: BrickTone.warning,
              icon: Icons.info_outline,
            ),
      body: BrickAsyncView<ReviewView>(
        state: _loadState(review),
        isEmpty: (value) => value.snapshot.next.isEmpty,
        data: (_, value) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _LayoutChoice(target: target, grid: grid),
            Expanded(
              child: grid
                  ? ReviewGrid(target: target)
                  : ReviewDeck(target: target, view: value),
            ),
          ],
        ),
        empty: (_) => ReviewEnd(target: target),
        error: (_, failure) => _ReviewError(target: target, failure: failure),
      ),
    );
  }
}

class _LayoutChoice extends ConsumerWidget {
  const new({required this.target, required this.grid});

  final ReviewTarget target;
  final bool grid;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return BrickSegmentedChoice<bool>(
      selected: grid,
      onChanged: (value) {
        if (value == grid) return;
        ref.invalidate(reviewGridControllerProvider(target));
        ref.read(reviewGridModeProvider(target).notifier).toggle();
      },
      segments: [
        BrickSegment(value: false, label: l10n.reviewShowDeck),
        BrickSegment(value: true, label: l10n.reviewShowGrid),
      ],
    );
  }
}

class _ReviewError extends ConsumerWidget {
  const new({required this.target, required this.failure});

  final ReviewTarget target;
  final Object failure;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final failure = this.failure;
    if (failure is ReviewEmptyQueue) {
      return BrickEmptyState(
        icon: Icons.check_circle_outline,
        title: l10n.reviewEmptyQueueTitle,
        message: l10n.reviewEmptyQueueMessage,
      );
    }
    return BrickEmptyState(
      icon: Icons.error_outline,
      title: l10n.reviewFailure(
        failure is ReviewFailure ? failure : const ReviewUnexpected('app'),
      ),
      action: BrickButton(
        label: l10n.reviewRetry,
        variant: BrickButtonVariant.secondary,
        onPressed: () => ref.invalidate(reviewControllerProvider(target)),
      ),
    );
  }
}

void openTray(BuildContext context, String sessionId) =>
    context.push(ReviewRoute.tray(sessionId));

BrickLoadState<ReviewView> _loadState(
  AsyncValue<Result<ReviewView, ReviewFailure>> review,
) {
  return switch (review) {
    AsyncData(value: Ok(:final value)) => BrickLoaded(value),
    AsyncData(value: Err(:final failure)) => BrickLoadFailed(failure),
    AsyncError() => const BrickLoadFailed(ReviewUnexpected('app.unexpected')),
    AsyncLoading() => const BrickLoading(),
  };
}
