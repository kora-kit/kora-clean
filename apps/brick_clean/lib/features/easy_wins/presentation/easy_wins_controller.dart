import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/easy_wins/data/easy_wins_providers.dart';
import 'package:brick_clean/features/easy_wins/domain/duplicate_group.dart';
import 'package:brick_clean/features/easy_wins/domain/easy_wins_failure.dart';
import 'package:brick_clean/features/easy_wins/domain/scan.dart';
import 'package:brick_clean/features/easy_wins/presentation/easy_wins_view.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'easy_wins_controller.g.dart';

@riverpod
class EasyWinsController extends _$EasyWinsController {
  @override
  Future<Result<EasyWinsView, EasyWinsFailure>> build() =>
      _load(const EasyWinsView());

  Future<void> scan(SuggestionKind kind) async {
    final view = _idle;
    if (view == null) return;
    _set(view.copyWith(scanning: kind, notice: null, progress: null));
    final scanned = await ref.read(suggestionScannerProvider).run({
      kind,
    }, _onProgress);
    final notice = switch (scanned) {
      Ok() || Err(failure: ScanCancelled()) => null,
      Err(:final failure) => failure,
    };
    await _reload(kind, notice: notice);
  }

  Future<void> cancelScan() => ref.read(suggestionScannerProvider).cancel();

  void toggleKeep(DuplicateGroup group, String assetId) {
    final view = _idle;
    if (view == null) return;
    final keepers = {...view.keepersOf(group)};
    if (!keepers.remove(assetId)) keepers.add(assetId);
    _set(view.copyWith(choices: {...view.choices, group.groupId: keepers}));
  }

  Future<void> resolve(SuggestionKind kind, DuplicateGroup group) async {
    final view = _idle;
    if (view == null) return;
    _set(view.copyWith(busy: true, notice: null));
    final resolved = await ref
        .read(easyWinsRepositoryProvider)
        .resolve(group.groupId, view.keepersOf(group));
    switch (resolved) {
      case Ok(:final value):
        await _reload(kind, traySessionId: value.sessionId);
      case Err(:final failure):
        await _reload(kind, notice: failure);
    }
  }

  Future<void> dismiss(SuggestionKind kind, DuplicateGroup group) async {
    final view = _idle;
    if (view == null) return;
    _set(view.copyWith(busy: true, notice: null));
    final dismissed = await ref
        .read(easyWinsRepositoryProvider)
        .dismiss(group.groupId);
    await _reload(
      kind,
      notice: switch (dismissed) {
        Ok() => null,
        Err(:final failure) => failure,
      },
    );
  }

  EasyWinsView? get _current => switch (state) {
    AsyncData(value: Ok(:final value)) => value,
    _ => null,
  };

  EasyWinsView? get _idle {
    final view = _current;
    return view == null || !view.idle ? null : view;
  }

  void _set(EasyWinsView view) => state = AsyncData(Ok(view));

  void _onProgress(ScanProgress progress) {
    final view = _current;
    if (view != null) _set(view.copyWith(progress: progress));
  }

  Future<void> _reload(
    SuggestionKind kind, {
    EasyWinsFailure? notice,
    String? traySessionId,
  }) async {
    final base = _current ?? const EasyWinsView();
    state = AsyncData(
      await _load(
        base.copyWith(
          scanning: null,
          busy: false,
          progress: null,
          notice: notice,
          noticeKind: notice == null ? null : kind,
          traySessionId: traySessionId ?? base.traySessionId,
          trayKind: traySessionId == null ? base.trayKind : kind,
          choices: const {},
        ),
      ),
    );
  }

  Future<Result<EasyWinsView, EasyWinsFailure>> _load(EasyWinsView base) async {
    final repository = ref.read(easyWinsRepositoryProvider);
    final lists = <SuggestionKind, DuplicateList>{};
    for (final kind in SuggestionKind.values) {
      switch (await repository.groups(kind)) {
        case Ok(:final value):
          lists[kind] = value;
        case Err(failure: ScanNotRun()):
          break;
        case Err(:final failure):
          return Err(failure);
      }
    }
    return Ok(base.copyWith(lists: lists));
  }
}
