import 'package:brick_clean/features/burst/domain/burst_failure.dart';
import 'package:brick_clean/l10n/app_localizations.dart';

extension BurstText on AppLocalizations {
  String burstFailure(Object? failure) => switch (failure) {
    BurstRefused(:final reason) => switch (reason) {
      BurstRefusal.unreadable || BurstRefusal.notABurst => burstUnavailable,
      BurstRefusal.decidedRemove => burstDecidedRemove,
      BurstRefusal.unavailable => reviewFailureItemUnavailable,
      BurstRefusal.inBatch => reviewFailureItemLocked,
    },
    BurstUnexpected(:final code) => reviewFailureUnexpected(code),
    _ => reviewFailureUnexpected('app'),
  };
}
