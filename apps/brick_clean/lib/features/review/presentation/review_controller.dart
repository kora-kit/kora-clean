import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/review/data/review_providers.dart';
import 'package:brick_clean/features/review/domain/review_failure.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/domain/review_repository.dart';
import 'package:brick_clean/features/review/domain/review_snapshot.dart';
import 'package:brick_clean/features/review/presentation/review_view.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'review_controller.g.dart';

@riverpod
class ReviewController extends _$ReviewController {
  @override
  Future<Result<ReviewView, ReviewFailure>> build(ReviewTarget target) async {
    final queue = target.queue;
    var members = const <String>[];
    if (queue is AlbumQueue) {
      final read = await ref.read(albumSourceProvider).members(queue.albumId);
      if (read == null) return const Err(ReviewAlbumGone());
      members = read;
    }
    final started = await ref
        .read(reviewRepositoryProvider)
        .start(target, albumMembers: members);
    return switch (started) {
      Ok(:final value) => Ok(ReviewView(snapshot: value)),
      Err(:final failure) => Err(failure),
    };
  }

  Future<void> decide(Decision decision) async {
    final view = _view;
    if (view == null || view.snapshot.next.isEmpty) return;
    final assetId = view.snapshot.next.first.assetId;
    await _apply(
      view,
      (repository) =>
          repository.record(view.snapshot.sessionId, assetId, decision),
    );
  }

  Future<void> undo() async {
    final view = _view;
    if (view == null || !view.snapshot.canUndo) return;
    await _apply(view, (repository) async {
      final undone = await repository.undo(view.snapshot.sessionId);
      return switch (undone) {
        Ok(:final value) => Ok(value.snapshot),
        Err(:final failure) => Err(failure),
      };
    });
  }

  Future<void> reload() async {
    final view = _view;
    if (view == null) return;
    await _apply(
      view,
      (repository) => repository.resume(view.snapshot.sessionId),
    );
  }

  void replace(ReviewSnapshot snapshot) {
    if (state case AsyncData(value: Ok(:final value))) {
      state = AsyncData(Ok(value.copyWith(snapshot: snapshot, notice: null)));
    }
  }

  ReviewView? get _view => switch (state) {
    AsyncData(value: Ok(:final value)) when !value.busy => value,
    _ => null,
  };

  Future<void> _apply(
    ReviewView view,
    ReviewResult<ReviewSnapshot> Function(ReviewRepository repository) action,
  ) async {
    state = AsyncData(Ok(view.copyWith(busy: true, notice: null)));
    final result = await action(ref.read(reviewRepositoryProvider));
    state = AsyncData(
      Ok(switch (result) {
        Ok(:final value) => ReviewView(snapshot: value),
        Err(:final failure) => view.copyWith(notice: failure),
      }),
    );
  }
}
