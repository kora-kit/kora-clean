import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/review/data/review_providers.dart';
import 'package:brick_clean/features/review/domain/review_failure.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/presentation/review_controller.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'review_grid_controller.freezed.dart';
part 'review_grid_controller.g.dart';

sealed class GridNotice {
  const new();
}

final class GridFailed extends GridNotice {
  const new(this.failure);

  final ReviewFailure failure;
}

final class GridDropped extends GridNotice {
  const new(this.count);

  final int count;
}

final class GridLeftTray extends GridNotice {
  const new(this.count);

  final int count;
}

@freezed
abstract class GridState with _$GridState {
  const factory({
    required String sessionId,
    required List<ReviewItem> items,
    @Default({}) Set<String> selected,
    @Default(false) bool busy,
    GridNotice? notice,
  }) = _GridState;
}

@riverpod
class ReviewGridMode extends _$ReviewGridMode {
  @override
  bool build(ReviewTarget target) => false;

  void toggle() => state = !state;
}

@riverpod
class ReviewGridController extends _$ReviewGridController {
  @override
  Future<Result<GridState, ReviewFailure>> build(ReviewTarget target) async {
    final review = await ref.read(reviewControllerProvider(target).future);
    switch (review) {
      case Err(:final failure):
        return Err(failure);
      case Ok(value: final view):
        final sessionId = view.snapshot.sessionId;
        final items = await ref
            .read(reviewRepositoryProvider)
            .queueItems(sessionId);
        return switch (items) {
          Ok(:final value) => Ok(GridState(sessionId: sessionId, items: value)),
          Err(:final failure) => Err(failure),
        };
    }
  }

  void toggle(ReviewItem item) =>
      select(item, select: !(_view?.selected.contains(item.assetId) ?? true));

  void select(ReviewItem item, {required bool select}) {
    final view = _view;
    if (view == null) return;
    final selected = {...view.selected};
    if (select) {
      selected.add(item.assetId);
    } else {
      selected.remove(item.assetId);
    }
    _set(view.copyWith(selected: selected, notice: null));
  }

  void selectAll() {
    final view = _view;
    if (view == null) return;
    _set(
      view.copyWith(
        selected: {for (final item in view.items) item.assetId},
        notice: null,
      ),
    );
  }

  void clear() {
    final view = _view;
    if (view != null) _set(view.copyWith(selected: {}, notice: null));
  }

  Future<void> decide(Decision decision) async {
    final view = _view;
    if (view == null || view.selected.isEmpty) return;
    _set(view.copyWith(busy: true, notice: null));
    final result = await ref
        .read(reviewRepositoryProvider)
        .recordMany(view.sessionId, view.selected.toList(), decision);
    switch (result) {
      case Ok(:final value):
        ref
            .read(reviewControllerProvider(target).notifier)
            .replace(value.snapshot);
        await _reload(
          value.droppedUnavailable > 0
              ? GridDropped(value.droppedUnavailable)
              : null,
        );
      case Err(:final failure):
        _set(view.copyWith(notice: GridFailed(failure)));
    }
  }

  Future<void> protect() async {
    final view = _view;
    if (view == null || view.selected.isEmpty) return;
    _set(view.copyWith(busy: true, notice: null));
    final repository = ref.read(reviewRepositoryProvider);
    final result = await repository.setProtected(
      view.selected.toList(),
      protected: true,
    );
    switch (result) {
      case Ok(:final value):
        final snapshot = await repository.resume(view.sessionId);
        if (snapshot case Ok(value: final snapshot)) {
          ref.read(reviewControllerProvider(target).notifier).replace(snapshot);
        }
        await _reload(value.leftTray > 0 ? GridLeftTray(value.leftTray) : null);
      case Err(:final failure):
        _set(view.copyWith(notice: GridFailed(failure)));
    }
  }

  GridState? get _view => switch (state) {
    AsyncData(value: Ok(:final value)) when !value.busy => value,
    _ => null,
  };

  void _set(GridState view) => state = AsyncData(Ok(view));

  Future<void> _reload(GridNotice? notice) async {
    final current = switch (state) {
      AsyncData(value: Ok(:final value)) => value,
      _ => null,
    };
    if (current == null) return;
    final items = await ref
        .read(reviewRepositoryProvider)
        .queueItems(current.sessionId);
    _set(switch (items) {
      Ok(:final value) => GridState(
        sessionId: current.sessionId,
        items: value,
        notice: notice,
      ),
      Err(:final failure) => current.copyWith(
        busy: false,
        notice: GridFailed(failure),
      ),
    });
  }
}
