import 'package:brick_clean/features/insights/domain/export_saver.dart';
import 'package:brick_clean/features/insights/domain/insights_failure.dart';
import 'package:brick_clean/l10n/app_localizations.dart';

extension InsightsText on AppLocalizations {
  String insightsFailure(InsightsFailure failure) => switch (failure) {
    InsightsLocked() => reviewFailureLocked,
    InsightsNewerData() => reviewFailureNewerData,
    ExportNotWritable() => insightsFailureNotWritable,
    InsightsUnexpected(:final code) => reviewFailureUnexpected(code),
  };

  String saveOutcome(SaveOutcome outcome) => switch (outcome) {
    SaveOutcome.saved => exportSaved,
    SaveOutcome.cancelled => exportCancelled,
    SaveOutcome.failed => exportFailed,
  };
}
