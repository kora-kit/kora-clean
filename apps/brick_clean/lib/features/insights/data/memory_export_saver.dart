import 'dart:typed_data';

import 'package:brick_clean/features/insights/domain/export_saver.dart';

class MemoryExportSaver implements ExportSaver {
  new({this.outcome = SaveOutcome.saved});

  SaveOutcome outcome;
  final Map<String, Uint8List> saved = {};

  @override
  Future<SaveOutcome> save(String fileName, Uint8List bytes) async {
    if (outcome == SaveOutcome.saved) saved[fileName] = bytes;
    return outcome;
  }
}
