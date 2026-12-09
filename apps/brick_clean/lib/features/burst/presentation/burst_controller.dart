import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/burst/data/burst_providers.dart';
import 'package:brick_clean/features/burst/domain/burst.dart';
import 'package:brick_clean/features/burst/domain/burst_failure.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'burst_controller.freezed.dart';
part 'burst_controller.g.dart';

@freezed
abstract class BurstTarget with _$BurstTarget {
  const factory({
    required String sessionId,
    required String assetId,
    required String platformId,
  }) = _BurstTarget;
}

@freezed
abstract class BurstView with _$BurstView {
  const factory({
    required BurstPickerData data,
    required Set<String> remove,
    @Default(false) bool busy,
    @Default(false) bool saved,
    BurstFailure? notice,
  }) = _BurstView;
}

@riverpod
class BurstController extends _$BurstController {
  @override
  Future<Result<BurstView, BurstFailure>> build(BurstTarget target) async {
    final loaded = await ref
        .read(burstLoaderProvider)
        .load(
          sessionId: target.sessionId,
          burstAssetId: target.assetId,
          burstPlatformId: target.platformId,
        );
    return switch (loaded) {
      Ok(:final value) => Ok(
        BurstView(
          data: value,
          remove: {
            for (final frame in value.frames)
              if (!frame.suggestKeep) frame.item.assetId,
          },
        ),
      ),
      Err(:final failure) => Err(failure),
    };
  }

  void toggle(String assetId) {
    final view = _view;
    if (view == null) return;
    final remove = {...view.remove};
    if (!remove.remove(assetId)) remove.add(assetId);
    state = AsyncData(Ok(view.copyWith(remove: remove, notice: null)));
  }

  Future<void> accept() async {
    final view = _view;
    if (view == null) return;
    state = AsyncData(Ok(view.copyWith(busy: true, notice: null)));
    final resolved = await ref
        .read(burstRepositoryProvider)
        .resolve(
          sessionId: target.sessionId,
          burstAssetId: target.assetId,
          remove: view.remove.toList(growable: false),
        );
    if (!ref.mounted) return;
    state = AsyncData(
      Ok(switch (resolved) {
        Ok() => view.copyWith(saved: true),
        Err(:final failure) => view.copyWith(notice: failure),
      }),
    );
  }

  BurstView? get _view => switch (state) {
    AsyncData(value: Ok(:final value)) when !value.busy && !value.saved =>
      value,
    _ => null,
  };
}
