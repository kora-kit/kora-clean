import 'dart:typed_data';

enum SaveOutcome { saved, cancelled, failed }

abstract interface class ExportSaver {
  Future<SaveOutcome> save(String fileName, Uint8List bytes);
}
