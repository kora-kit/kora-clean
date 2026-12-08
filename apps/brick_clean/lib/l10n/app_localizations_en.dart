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
  String get accessExplainerTitle => 'Your photos stay where they are';

  @override
  String get accessExplainerMessage =>
      'Brick Clean reads the list of your photos and videos and small previews, on this device only. It never uploads anything, and nothing is removed unless you confirm it in the system\'s own dialog.';

  @override
  String get accessContinue => 'Continue';

  @override
  String get accessDeniedTitle => 'Brick Clean can\'t see your photos';

  @override
  String get accessDeniedMessage =>
      'Without access there is nothing to review. You can allow access in Settings at any time; your past decisions are kept.';

  @override
  String get accessOpenSettings => 'Open Settings';

  @override
  String get accessAskAgain => 'Ask again';

  @override
  String get accessRestrictedTitle =>
      'Photo access is turned off on this device';

  @override
  String get accessRestrictedMessage =>
      'A device setting, such as parental controls, prevents access to photos. Only the person who manages this device can change it.';

  @override
  String get accessPartialMessage =>
      'Brick Clean sees only the photos and videos you selected.';

  @override
  String get accessChangeSelection => 'Change selection';

  @override
  String libraryPhotos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos',
      one: '1 photo',
      zero: 'No photos',
    );
    return '$_temp0';
  }

  @override
  String libraryVideos(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count videos',
      one: '1 video',
      zero: 'No videos',
    );
    return '$_temp0';
  }

  @override
  String get libraryReviewLater =>
      'Reviewing these one by one is not available in this version yet.';

  @override
  String get libraryEmptyTitle => 'No photos or videos found';

  @override
  String get libraryEmptyMessage =>
      'When you take photos or share more of your library, they will appear here.';

  @override
  String get libraryRetry => 'Try again';

  @override
  String get libraryFailureLocked =>
      'Your review data could not be unlocked on this device.';

  @override
  String get libraryFailureNewerData =>
      'This data was saved by a newer version of Brick Clean. Update the app to open it.';

  @override
  String get libraryFailureInvalidPage =>
      'Your library could not be read completely. Try again.';

  @override
  String get libraryFailureStale =>
      'Your library changed while it was being read. Try again.';

  @override
  String libraryFailureUnexpected(String code) {
    return 'Something went wrong ($code).';
  }
}
