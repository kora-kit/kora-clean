// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Brick Clean';

  @override
  String get homeTitle => 'Brick Clean';

  @override
  String get homeReadyTitle => 'Nothing to review yet';

  @override
  String get homeReadyMessage =>
      'Your decisions will be stored encrypted on this device. Reviewing your photos and videos is not available in this version.';

  @override
  String get homeRetry => 'Try again';

  @override
  String get homeFailureLocked =>
      'Your review data could not be unlocked on this device.';

  @override
  String get homeFailureNewerData =>
      'This data was saved by a newer version of Brick Clean. Update the app to open it.';

  @override
  String homeFailureUnexpected(String code) {
    return 'Something went wrong ($code).';
  }
}
