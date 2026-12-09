import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/convert/domain/conversion.dart';
import 'package:brick_clean/features/convert/domain/conversion_failure.dart';

typedef ConversionResult<T> = Future<Result<T, ConversionFailure>>;

abstract interface class ConversionRepository {
  ConversionResult<ConversionPlan> plan({
    required String sessionId,
    required String assetId,
    required ConversionKind kind,
    int? freeBytes,
  });

  ConversionResult<int> record(String planId, ConverterOutcome outcome);

  ConversionResult<NewItemProtection> protectNewItem(String planId);
}
