import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Brick Clean'**
  String get appTitle;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Brick Clean'**
  String get homeTitle;

  /// No description provided for @accessExplainerTitle.
  ///
  /// In en, this message translates to:
  /// **'Your photos stay where they are'**
  String get accessExplainerTitle;

  /// No description provided for @accessExplainerMessage.
  ///
  /// In en, this message translates to:
  /// **'Brick Clean reads the list of your photos and videos and small previews, on this device only. It never uploads anything, and nothing is removed unless you confirm it in the system\'s own dialog.'**
  String get accessExplainerMessage;

  /// No description provided for @accessContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get accessContinue;

  /// No description provided for @accessDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Brick Clean can\'t see your photos'**
  String get accessDeniedTitle;

  /// No description provided for @accessDeniedMessage.
  ///
  /// In en, this message translates to:
  /// **'Without access there is nothing to review. You can allow access in Settings at any time; your past decisions are kept.'**
  String get accessDeniedMessage;

  /// No description provided for @accessOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get accessOpenSettings;

  /// No description provided for @accessAskAgain.
  ///
  /// In en, this message translates to:
  /// **'Ask again'**
  String get accessAskAgain;

  /// No description provided for @accessRestrictedTitle.
  ///
  /// In en, this message translates to:
  /// **'Photo access is turned off on this device'**
  String get accessRestrictedTitle;

  /// No description provided for @accessRestrictedMessage.
  ///
  /// In en, this message translates to:
  /// **'A device setting, such as parental controls, prevents access to photos. Only the person who manages this device can change it.'**
  String get accessRestrictedMessage;

  /// No description provided for @accessPartialMessage.
  ///
  /// In en, this message translates to:
  /// **'Brick Clean sees only the photos and videos you selected.'**
  String get accessPartialMessage;

  /// No description provided for @accessChangeSelection.
  ///
  /// In en, this message translates to:
  /// **'Change selection'**
  String get accessChangeSelection;

  /// No description provided for @libraryPhotos.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No photos} =1{1 photo} other{{count} photos}}'**
  String libraryPhotos(int count);

  /// No description provided for @libraryVideos.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No videos} =1{1 video} other{{count} videos}}'**
  String libraryVideos(int count);

  /// No description provided for @libraryReviewLater.
  ///
  /// In en, this message translates to:
  /// **'Reviewing these one by one is not available in this version yet.'**
  String get libraryReviewLater;

  /// No description provided for @libraryEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No photos or videos found'**
  String get libraryEmptyTitle;

  /// No description provided for @libraryEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'When you take photos or share more of your library, they will appear here.'**
  String get libraryEmptyMessage;

  /// No description provided for @libraryRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get libraryRetry;

  /// No description provided for @libraryFailureLocked.
  ///
  /// In en, this message translates to:
  /// **'Your review data could not be unlocked on this device.'**
  String get libraryFailureLocked;

  /// No description provided for @libraryFailureNewerData.
  ///
  /// In en, this message translates to:
  /// **'This data was saved by a newer version of Brick Clean. Update the app to open it.'**
  String get libraryFailureNewerData;

  /// No description provided for @libraryFailureInvalidPage.
  ///
  /// In en, this message translates to:
  /// **'Your library could not be read completely. Try again.'**
  String get libraryFailureInvalidPage;

  /// No description provided for @libraryFailureStale.
  ///
  /// In en, this message translates to:
  /// **'Your library changed while it was being read. Try again.'**
  String get libraryFailureStale;

  /// No description provided for @libraryFailureUnexpected.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong ({code}).'**
  String libraryFailureUnexpected(String code);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
