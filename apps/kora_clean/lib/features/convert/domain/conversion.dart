import 'package:freezed_annotation/freezed_annotation.dart';

part 'conversion.freezed.dart';

enum ConversionKind { videoCompression, pairedStill }

@freezed
abstract class ConversionPlan with _$ConversionPlan {
  const factory({
    required String planId,
    required ConversionKind kind,
    required int videoBitrate,
    required int shortSide,
    int? originalSize,
    int? estimatedSize,
  }) = _ConversionPlan;
}

enum NewItemProtection { protected, whenSynced }

sealed class ConverterOutcome {
  const new();
}

final class ConverterWritten extends ConverterOutcome {
  const new({required this.platformId, required this.byteSize});

  final String platformId;
  final int byteSize;
}

final class ConverterRefused extends ConverterOutcome {
  const new(this.code);

  final String code;
}
