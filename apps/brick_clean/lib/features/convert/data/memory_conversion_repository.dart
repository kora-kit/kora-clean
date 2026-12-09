import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/convert/domain/conversion.dart';
import 'package:brick_clean/features/convert/domain/conversion_failure.dart';
import 'package:brick_clean/features/convert/domain/conversion_repository.dart';

class MemoryConversionRepository implements ConversionRepository {
  new({this.planFailure});

  final ConversionFailure? planFailure;
  final Map<String, ConverterOutcome> recorded = {};
  final Set<String> protectedPlans = {};
  int trayCount = 0;
  int _plans = 0;

  @override
  ConversionResult<ConversionPlan> plan({
    required String sessionId,
    required String assetId,
    required ConversionKind kind,
    int? freeBytes,
  }) async {
    final failure = planFailure;
    if (failure != null) return Err(failure);
    _plans++;
    return Ok(
      ConversionPlan(
        planId: 'plan-$_plans',
        kind: kind,
        videoBitrate: 6000000,
        shortSide: 1080,
        originalSize: 400000000,
        estimatedSize: kind == ConversionKind.videoCompression
            ? 120000000
            : null,
      ),
    );
  }

  @override
  ConversionResult<NewItemProtection> protectNewItem(String planId) async {
    if (recorded[planId] is! ConverterWritten) {
      return const Err(ConversionUnexpected('clean.conversion.not_written'));
    }
    protectedPlans.add(planId);
    return const Ok(NewItemProtection.whenSynced);
  }

  @override
  ConversionResult<int> record(String planId, ConverterOutcome outcome) async {
    recorded[planId] = outcome;
    if (outcome is ConverterWritten) trayCount++;
    return Ok(trayCount);
  }
}
