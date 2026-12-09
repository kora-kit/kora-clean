import 'dart:async';

import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/convert/data/convert_providers.dart';
import 'package:brick_clean/features/convert/domain/conversion.dart';
import 'package:brick_clean/features/convert/domain/conversion_failure.dart';
import 'package:brick_clean/features/convert/domain/conversion_runner.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'conversion_controller.freezed.dart';
part 'conversion_controller.g.dart';

enum ConversionPhase { planning, ready, converting, done, failed }

@freezed
abstract class ConversionTarget with _$ConversionTarget {
  const factory({
    required String sessionId,
    required String assetId,
    required String platformId,
    required ConversionKind kind,
  }) = _ConversionTarget;
}

@freezed
abstract class ConversionView with _$ConversionView {
  const factory({
    required ConversionPhase phase,
    ConversionPlan? plan,
    double? progress,
    ConversionFailure? failure,
    NewItemProtection? protection,
    @Default(false) bool protecting,
  }) = _ConversionView;
}

@riverpod
class ConversionController extends _$ConversionController {
  StreamSubscription<double>? _progress;
  late ConversionRunner _runner;
  var _converting = false;

  @override
  ConversionView build(ConversionTarget target) {
    _runner = ref.watch(conversionRunnerProvider);
    ref.onDispose(() {
      unawaited(_progress?.cancel());
      if (_converting) unawaited(_runner.cancel());
    });
    unawaited(Future.microtask(_plan));
    return const ConversionView(phase: ConversionPhase.planning);
  }

  Future<void> _plan() async {
    final planned = await _runner.plan(
      sessionId: target.sessionId,
      assetId: target.assetId,
      kind: target.kind,
    );
    if (!ref.mounted) return;
    state = switch (planned) {
      Ok(:final value) => ConversionView(
        phase: ConversionPhase.ready,
        plan: value,
      ),
      Err(:final failure) => ConversionView(
        phase: ConversionPhase.failed,
        failure: failure,
      ),
    };
  }

  Future<void> start() async {
    final plan = state.plan;
    if (plan == null || state.phase != ConversionPhase.ready) return;
    final runner = _runner;
    _converting = true;
    state = state.copyWith(phase: ConversionPhase.converting, progress: null);
    _progress = runner.progress.listen((value) {
      if (ref.mounted && state.phase == ConversionPhase.converting) {
        state = state.copyWith(progress: value.clamp(0, 1));
      }
    });
    final result = await runner.run(plan, target.platformId);
    _converting = false;
    unawaited(_progress?.cancel());
    _progress = null;
    if (!ref.mounted) return;
    state = switch (result) {
      Ok() => state.copyWith(phase: ConversionPhase.done),
      Err(:final failure) => state.copyWith(
        phase: ConversionPhase.failed,
        failure: failure,
      ),
    };
  }

  Future<void> cancel() => _runner.cancel();

  Future<void> protectNewItem() async {
    final plan = state.plan;
    if (plan == null || state.phase != ConversionPhase.done) return;
    if (state.protecting || state.protection != null) return;
    state = state.copyWith(protecting: true);
    final result = await _runner.protectNewItem(plan);
    if (!ref.mounted) return;
    state = switch (result) {
      Ok(:final value) => state.copyWith(protecting: false, protection: value),
      Err(:final failure) => state.copyWith(
        protecting: false,
        failure: failure,
      ),
    };
  }
}
