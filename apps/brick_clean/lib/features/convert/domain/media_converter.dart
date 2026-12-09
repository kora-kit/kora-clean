import 'package:brick_clean/features/convert/domain/conversion.dart';

abstract interface class MediaConverter {
  Future<int?> freeSpace();

  Future<ConverterOutcome> convert(String platformId, ConversionPlan plan);

  Stream<double> get progress;

  Future<void> cancel();

  Future<int?> librarySize(String platformId);
}
