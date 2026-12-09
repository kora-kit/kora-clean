import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/convert/domain/conversion.dart';
import 'package:brick_clean/features/convert/domain/conversion_failure.dart';
import 'package:brick_clean/features/convert/domain/conversion_repository.dart';
import 'package:brick_clean/src/rust/api/conversion.dart' as rust;
import 'package:brick_clean/src/rust/api/engine.dart' as rust;

class BridgeConversionRepository implements ConversionRepository {
  const new(this._engine);

  final Future<rust.CleanEngine> Function() _engine;

  @override
  ConversionResult<ConversionPlan> plan({
    required String sessionId,
    required String assetId,
    required ConversionKind kind,
    int? freeBytes,
  }) => _guard(() async {
    final plan = await (await _engine()).planConversion(
      sessionId: sessionId,
      assetId: assetId,
      kind: switch (kind) {
        ConversionKind.videoCompression =>
          rust.CleanConversionKind.videoCompression,
        ConversionKind.pairedStill => rust.CleanConversionKind.pairedStill,
      },
      freeBytes: freeBytes,
    );
    return ConversionPlan(
      planId: plan.planId,
      kind: kind,
      videoBitrate: plan.videoBitrate,
      shortSide: plan.shortSide,
      originalSize: plan.originalSize,
      estimatedSize: plan.estimatedSize,
    );
  });

  @override
  ConversionResult<int> record(String planId, ConverterOutcome outcome) =>
      _guard(() async {
        final recorded = await (await _engine()).recordConversion(
          planId: planId,
          report: switch (outcome) {
            ConverterWritten(:final platformId, :final byteSize) =>
              rust.CleanConversionReport.written(
                platformId: platformId,
                byteSize: byteSize,
              ),
            ConverterRefused(:final code) => rust.CleanConversionReport.failed(
              code: code,
            ),
          },
        );
        return recorded.trayCount;
      });

  @override
  ConversionResult<NewItemProtection> protectNewItem(String planId) => _guard(
    () async {
      final protection = await (await _engine()).protectNewItem(planId: planId);
      return switch (protection) {
        rust.CleanNewItemProtection.protected => NewItemProtection.protected,
        rust.CleanNewItemProtection.whenSynced => NewItemProtection.whenSynced,
      };
    },
  );

  Future<Result<T, ConversionFailure>> _guard<T>(
    Future<T> Function() call,
  ) async {
    try {
      return Ok(await call());
    } on rust.CleanFailure catch (failure) {
      return Err(switch (failure.code) {
        'clean.conversion.not_on_device' => const ConversionRefused(
          ConversionRefusal.notOnDevice,
        ),
        'clean.conversion.little_to_gain' => const ConversionRefused(
          ConversionRefusal.littleToGain,
        ),
        'clean.conversion.wrong_kind' => const ConversionRefused(
          ConversionRefusal.wrongKind,
        ),
        'clean.conversion.unknown_size' => const ConversionRefused(
          ConversionRefusal.unknownSize,
        ),
        'clean.conversion.not_enough_space' => const ConversionRefused(
          ConversionRefusal.notEnoughSpace,
        ),
        'clean.conversion.not_smaller' => const ConversionRefused(
          ConversionRefusal.notSmaller,
        ),
        'clean.decision.item_unavailable' => const ConversionRefused(
          ConversionRefusal.itemUnavailable,
        ),
        'clean.decision.item_locked' => const ConversionRefused(
          ConversionRefusal.itemInBatch,
        ),
        final code => ConversionUnexpected(code),
      });
    }
  }
}
