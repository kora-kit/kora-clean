import 'dart:convert';

import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/insights/domain/export_saver.dart';
import 'package:brick_clean/features/insights/domain/insights_failure.dart';
import 'package:brick_clean/features/insights/domain/insights_repository.dart';

class DataExporter {
  const new(this._repository, this._saver);

  final InsightsRepository _repository;
  final ExportSaver _saver;

  Future<Result<SaveOutcome, InsightsFailure>> run(DateTime now) async {
    switch (await _repository.export(now)) {
      case Err(:final failure):
        return Err(failure);
      case Ok(value: final file):
        final outcome = await _saver.save(
          fileName(now),
          utf8.encode(file.json),
        );
        return Ok(outcome);
    }
  }

  static String fileName(DateTime now) {
    String two(int value) => value.toString().padLeft(2, '0');
    return 'brick-clean-export-${now.year}-${two(now.month)}-'
        '${two(now.day)}.json';
  }
}
