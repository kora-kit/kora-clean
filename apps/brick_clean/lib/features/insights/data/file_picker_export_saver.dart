import 'package:brick_clean/features/insights/domain/export_saver.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';

class FilePickerExportSaver implements ExportSaver {
  const new();

  @override
  Future<SaveOutcome> save(String fileName, Uint8List bytes) async {
    try {
      final saved = await FilePicker.saveFile(
        fileName: fileName,
        bytes: bytes,
        mimeType: 'application/json',
      );
      return saved == null ? SaveOutcome.cancelled : SaveOutcome.saved;
    } on PlatformException {
      return SaveOutcome.failed;
    }
  }
}
