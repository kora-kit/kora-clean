import 'dart:async';

import 'package:brick_clean/features/convert/domain/conversion.dart';
import 'package:brick_clean/features/convert/domain/media_converter.dart';

class MemoryMediaConverter implements MediaConverter {
  new({this.free, this.outcome, this.library = const {}});

  final int? free;
  final ConverterOutcome? outcome;
  final Map<String, int> library;
  final List<String> converted = [];
  final _progress = StreamController<double>.broadcast();
  Completer<ConverterOutcome>? _running;

  @override
  Future<int?> freeSpace() async => free;

  @override
  Future<ConverterOutcome> convert(String platformId, ConversionPlan plan) {
    converted.add(platformId);
    final fixed = outcome;
    if (fixed != null) return Future.syncValue(fixed);
    final running = Completer<ConverterOutcome>();
    _running = running;
    return running.future;
  }

  void report(double value) => _progress.add(value);

  @override
  Stream<double> get progress => _progress.stream;

  @override
  Future<void> cancel() async {
    final running = _running;
    _running = null;
    if (running != null && !running.isCompleted) {
      running.complete(const ConverterRefused('cancelled'));
    }
  }

  @override
  Future<int?> librarySize(String platformId) async => library[platformId];
}
