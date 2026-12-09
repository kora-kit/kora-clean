import 'package:brick_clean/features/easy_wins/domain/easy_wins_failure.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';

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

  String unlockFailure(LifetimeUnlockFailure failure) => switch (failure) {
    LifetimeUnlockFailure.cancelled => unlockFailedCancelled,
    LifetimeUnlockFailure.storeUnavailable => unlockFailedStore,
    LifetimeUnlockFailure.notFound => unlockFailedNotFound,
    LifetimeUnlockFailure.unknown => unlockFailedUnknown,
  };
}
