import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/review/data/review_providers.dart';
import 'package:brick_clean/features/review/domain/removal_batch.dart';
import 'package:brick_clean/features/review/domain/review_failure.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/presentation/review_controller.dart';
import 'package:brick_clean/features/review/presentation/review_view.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'tray_controller.g.dart';

@riverpod
class TrayController extends _$TrayController {
  @override
  Future<Result<TrayView, ReviewFailure>> build(String sessionId) => _load();

  Future<void> setDecision(ReviewItem item, Decision decision) async {
    final view = _view;
    if (view == null) return;
    state = AsyncData(Ok(view.copyWith(busy: true, notice: null)));
    final recorded = await ref
        .read(reviewRepositoryProvider)
        .record(sessionId, item.assetId, decision);
    await _reload(
      notice: switch (recorded) {
        Ok() => null,
        Err(:final failure) => failure,
      },
    );
  }

  Future<void> commit() async {
    final view = _view;
    if (view == null) return;
    state = AsyncData(Ok(view.copyWith(busy: true, notice: null)));
    final committed = await ref
        .read(trayCommitterProvider)
        .commit(sessionId, batchSize: view.batchSize);
    switch (committed) {
      case Ok(:final value):
        await _reload(result: value);
      case Err(:final failure):
        await _reload(notice: failure);
    }
  }

  void chooseBatchSize(int? size) {
    final view = _view;
    if (view == null) return;
    final committer = ref.read(trayCommitterProvider);
    final count = size ?? view.summary.count;
    state = AsyncData(
      Ok(
        view.copyWith(batchSize: size, requests: committer.requestsFor(count)),
      ),
    );
  }

  void dismissResult() {
    final view = switch (state) {
      AsyncData(value: Ok(:final value)) => value,
      _ => null,
    };
    if (view != null) state = AsyncData(Ok(view.copyWith(result: null)));
  }

  TrayView? get _view => switch (state) {
    AsyncData(value: Ok(:final value)) when !value.busy => value,
    _ => null,
  };

  Future<void> _reload({BatchResult? result, ReviewFailure? notice}) async {
    final loaded = await _load();
    ref.invalidate(reviewControllerProvider);
    state = AsyncData(switch (loaded) {
      Ok(:final value) => Ok(value.copyWith(result: result, notice: notice)),
      Err() => loaded,
    });
  }

  Future<Result<TrayView, ReviewFailure>> _load() async {
    final repository = ref.read(reviewRepositoryProvider);
    final snapshot = await repository.resume(sessionId);
    final items = await repository.trayItems(sessionId);
    return switch ((snapshot, items)) {
      (Ok(value: final snapshot), Ok(value: final items)) => Ok(
        TrayView(
          items: items,
          summary: snapshot.tray,
          requests: ref
              .read(trayCommitterProvider)
              .requestsFor(snapshot.tray.count),
          pending: snapshot.pendingBatchId != null,
        ),
      ),
      (Err(:final failure), _) || (_, Err(:final failure)) => Err(failure),
    };
  }
}
