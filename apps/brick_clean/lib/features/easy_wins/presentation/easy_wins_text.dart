import 'package:brick_clean/features/easy_wins/domain/easy_wins_failure.dart';
import 'package:brick_clean/features/easy_wins/domain/scan.dart';
import 'package:brick_clean/l10n/app_localizations.dart';

extension EasyWinsText on AppLocalizations {
  String easyWinsFailure(EasyWinsFailure failure) => switch (failure) {
    EasyWinsLocked() => reviewFailureLocked,
    EasyWinsNewerData() => reviewFailureNewerData,
    ScanNotRun() => easyWinsFailureScanNotRun,
    ScanAlreadyRunning() => easyWinsFailureScanRunning,
    ScanCancelled() => easyWinsFailureCancelled,
    GroupGone() => easyWinsFailureGroupGone,
    GroupNeedsKeeper() => easyWinsFailureNeedsKeeper,
    GroupItemLocked() => reviewFailureItemLocked,
    EasyWinsUnexpected(:final code) => reviewFailureUnexpected(code),
  };

  String suggestionTitle(SuggestionKind kind) => switch (kind) {
    SuggestionKind.identical => queueIdentical,
    SuggestionKind.lookAlike => queueLookAlike,
    SuggestionKind.screenLookAlike => queueScreenLookAlike,
    SuggestionKind.videoLookAlike => queueVideoLookAlike,
    SuggestionKind.softShots => queueSoftShots,
  };

  String suggestionExplain(SuggestionKind kind) => switch (kind) {
    SuggestionKind.identical => identicalExplain,
    SuggestionKind.lookAlike => lookAlikeExplain,
    SuggestionKind.screenLookAlike => screenLookAlikeExplain,
    SuggestionKind.videoLookAlike => videoLookAlikeExplain,
    SuggestionKind.softShots => softShotsExplain,
  };

  String suggestionScan(SuggestionKind kind) => switch (kind) {
    SuggestionKind.identical => identicalScan,
    SuggestionKind.lookAlike => lookAlikeScan,
    SuggestionKind.screenLookAlike => screenLookAlikeScan,
    SuggestionKind.videoLookAlike => videoLookAlikeScan,
    SuggestionKind.softShots => softShotsScan,
  };

  String suggestionScanning(SuggestionKind kind) =>
      kind == SuggestionKind.identical ? identicalScanning : previewScanning;

  String groupTitle(SuggestionKind kind, int count) =>
      kind == SuggestionKind.identical
      ? identicalGroupTitle(count)
      : lookAlikeGroupTitle(count);

  String groupDetail(SuggestionKind kind, String size) =>
      kind == SuggestionKind.identical
      ? identicalGroupDetail(size)
      : lookAlikeGroupDetail(size);
}
