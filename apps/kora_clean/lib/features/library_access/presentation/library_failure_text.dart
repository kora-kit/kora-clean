import 'package:kora_clean/features/library_access/domain/library_failure.dart';
import 'package:kora_clean/l10n/app_localizations.dart';

extension LibraryFailureText on AppLocalizations {
  String libraryFailure(LibraryFailure failure) => switch (failure) {
    LibraryLocked() => libraryFailureLocked,
    LibraryNewerData() => libraryFailureNewerData,
    LibraryInvalidPage() => libraryFailureInvalidPage,
    LibraryStaleGeneration() => libraryFailureStale,
    LibraryUnexpected(:final code) => libraryFailureUnexpected(code),
  };
}
