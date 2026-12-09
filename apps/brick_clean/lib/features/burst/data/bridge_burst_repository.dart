import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/burst/domain/burst.dart';
import 'package:brick_clean/features/burst/domain/burst_failure.dart';
import 'package:brick_clean/features/burst/domain/burst_repository.dart';
import 'package:brick_clean/features/review/data/bridge_review_repository.dart';
import 'package:brick_clean/src/rust/api/burst.dart' as rust;
import 'package:brick_clean/src/rust/api/easy_wins.dart' as rust;
import 'package:brick_clean/src/rust/api/engine.dart' as rust;

class BridgeBurstRepository implements BurstRepository {
  const new(this._engine);

  final Future<rust.CleanEngine> Function() _engine;

  @override
  BurstResult<BurstPickerData> open({
    required String sessionId,
    required String burstAssetId,
    required List<BurstFrameSample> frames,
  }) => _guard(() async {
    final picker = await (await _engine()).openBurst(
      sessionId: sessionId,
      burstAssetId: burstAssetId,
      frames: frames.map(_input).toList(growable: false),
    );
    return BurstPickerData(
      representative: BridgeReviewRepository.itemOf(picker.representative),
      frames: [
        for (final frame in picker.frames)
          BurstChoice(
            item: BridgeReviewRepository.itemOf(frame.item),
            userPicked: frame.userPicked,
            suggestKeep: frame.suggestKeep,
          ),
      ],
      bestShot: picker.bestShot,
    );
  });

  @override
  BurstResult<int> resolve({
    required String sessionId,
    required String burstAssetId,
    required List<String> remove,
  }) => _guard(() async {
    final resolution = await (await _engine()).resolveBurst(
      sessionId: sessionId,
      burstAssetId: burstAssetId,
      remove: remove,
    );
    return resolution.removed;
  });

  static rust.CleanBurstFrameInput _input(BurstFrameSample sample) {
    final preview = sample.preview;
    return rust.CleanBurstFrameInput(
      platformId: sample.info.platformId,
      userPicked: sample.info.userPicked,
      capturedAtMs: sample.info.capturedAt.millisecondsSinceEpoch,
      pixelWidth: sample.info.width,
      pixelHeight: sample.info.height,
      preview: preview == null
          ? null
          : rust.CleanBurstPreview(
              width: preview.width,
              height: preview.height,
              layout: rust.CleanPixelLayout.rgba,
              pixels: preview.rgba,
            ),
    );
  }

  Future<Result<T, BurstFailure>> _guard<T>(Future<T> Function() call) async {
    try {
      return Ok(await call());
    } on rust.CleanFailure catch (failure) {
      return Err(switch (failure.code) {
        'clean.burst.not_a_burst' => const BurstRefused(BurstRefusal.notABurst),
        'clean.burst.decided_remove' => const BurstRefused(
          BurstRefusal.decidedRemove,
        ),
        'clean.decision.item_unavailable' || 'clean.decision.unknown_item' =>
          const BurstRefused(BurstRefusal.unavailable),
        'clean.decision.item_locked' => const BurstRefused(
          BurstRefusal.inBatch,
        ),
        final code => BurstUnexpected(code),
      });
    }
  }
}
