import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/convert/domain/conversion.dart';
import 'package:brick_clean/features/convert/domain/conversion_failure.dart';
import 'package:brick_clean/features/convert/domain/conversion_repository.dart';
import 'package:brick_clean/features/convert/domain/media_converter.dart';

class ConversionRunner {
  const new(this._repository, this._converter);

  final ConversionRepository _repository;
  final MediaConverter _converter;

  Stream<double> get progress => _converter.progress;

  ConversionResult<ConversionPlan> plan({
    required String sessionId,
    required String assetId,
    required ConversionKind kind,
  }) async => await _repository.plan(
    sessionId: sessionId,
    assetId: assetId,
    kind: kind,
    freeBytes: await _converter.freeSpace(),
  );

  ConversionResult<int> run(ConversionPlan plan, String platformId) async {
    final outcome = await _confirmed(
      await _converter.convert(platformId, plan),
    );
    final recorded = await _repository.record(plan.planId, outcome);
    return switch ((recorded, outcome)) {
      (Ok(:final value), ConverterWritten()) => Ok(value),
      (Ok(), ConverterRefused(:final code)) => Err(
        ConversionRefused(_refusal(code)),
      ),
      (Err(:final failure), _) => Err(failure),
    };
  }

  Future<void> cancel() => _converter.cancel();

  ConversionResult<NewItemProtection> protectNewItem(ConversionPlan plan) =>
      _repository.protectNewItem(plan.planId);

  Future<ConverterOutcome> _confirmed(ConverterOutcome outcome) async {
    if (outcome is! ConverterWritten) return outcome;
    final size = await _converter.librarySize(outcome.platformId);
    if (size == null) return const ConverterRefused(_notFound);
    return ConverterWritten(platformId: outcome.platformId, byteSize: size);
  }

  static const _notFound = 'new_item_not_found';

  static ConversionRefusal _refusal(String code) => switch (code) {
    'cancelled' => ConversionRefusal.cancelled,
    _notFound => ConversionRefusal.newItemNotFound,
    'unreadable' => ConversionRefusal.notOnDevice,
    _ => ConversionRefusal.failed,
  };
}
