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

  /// No description provided for @pendingCommitMessage.
  ///
  /// In en, this message translates to:
  /// **'A removal is waiting to finish. It will finish when Brick Clean can see your photos again.'**
  String get pendingCommitMessage;

  /// No description provided for @reviewQueuesTitle.
  ///
  /// In en, this message translates to:
  /// **'Review one by one'**
  String get reviewQueuesTitle;

  /// No description provided for @queueNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get queueNewest;

  /// No description provided for @queueOldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get queueOldest;

  /// No description provided for @queueLargest.
  ///
  /// In en, this message translates to:
  /// **'Largest first'**
  String get queueLargest;

  /// No description provided for @queueThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get queueThisMonth;

  /// No description provided for @queueMonth.
  ///
  /// In en, this message translates to:
  /// **'{month}'**
  String queueMonth(DateTime month);

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'Everything'**
  String get filterAll;

  /// No description provided for @filterPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get filterPhotos;

  /// No description provided for @filterVideos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get filterVideos;

  /// No description provided for @reviewFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get reviewFilterLabel;

  /// No description provided for @decisionKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get decisionKeep;

  /// No description provided for @decisionRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get decisionRemove;

  /// No description provided for @decisionSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get decisionSkip;

  /// No description provided for @reviewUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get reviewUndo;

  /// No description provided for @kindPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get kindPhoto;

  /// No description provided for @kindVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get kindVideo;

  /// No description provided for @reviewCardLabel.
  ///
  /// In en, this message translates to:
  /// **'{kind} from {date}'**
  String reviewCardLabel(String kind, String date);

  /// No description provided for @reviewNotOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Not on this device'**
  String get reviewNotOnDevice;

  /// No description provided for @reviewCompound.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 part} other{{count} parts}}'**
  String reviewCompound(int count);

  /// No description provided for @sizeKilobytes.
  ///
  /// In en, this message translates to:
  /// **'{value} KB'**
  String sizeKilobytes(double value);

  /// No description provided for @sizeMegabytes.
  ///
  /// In en, this message translates to:
  /// **'{value} MB'**
  String sizeMegabytes(double value);

  /// No description provided for @sizeGigabytes.
  ///
  /// In en, this message translates to:
  /// **'{value} GB'**
  String sizeGigabytes(double value);

  /// No description provided for @sizeAtLeast.
  ///
  /// In en, this message translates to:
  /// **'at least {size}'**
  String sizeAtLeast(String size);

  /// No description provided for @sizeUnknown.
  ///
  /// In en, this message translates to:
  /// **'size unknown'**
  String get sizeUnknown;

  /// No description provided for @reviewProgress.
  ///
  /// In en, this message translates to:
  /// **'{reviewed} reviewed, {left} left'**
  String reviewProgress(int reviewed, int left);

  /// No description provided for @trayEntry.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Tray is empty} =1{Tray: 1 item, {size}} other{Tray: {count} items, {size}}}'**
  String trayEntry(int count, String size);

  /// No description provided for @trayOpen.
  ///
  /// In en, this message translates to:
  /// **'Open tray'**
  String get trayOpen;

  /// No description provided for @trayTitle.
  ///
  /// In en, this message translates to:
  /// **'Removal tray'**
  String get trayTitle;

  /// No description provided for @trayUnavailable.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item is no longer in your library and was left out.} other{{count} items are no longer in your library and were left out.}}'**
  String trayUnavailable(int count);

  /// No description provided for @trayEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your tray is empty'**
  String get trayEmptyTitle;

  /// No description provided for @trayEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Items you mark for removal wait here until you move them to the system trash.'**
  String get trayEmptyMessage;

  /// No description provided for @trayKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get trayKeep;

  /// No description provided for @trayUndecide.
  ///
  /// In en, this message translates to:
  /// **'Review again'**
  String get trayUndecide;

  /// No description provided for @trayCommit.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Move 1 item to the system trash} other{Move {count} items to the system trash}}'**
  String trayCommit(int count);

  /// No description provided for @trayConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Move 1 item to the system trash?} other{Move {count} items to the system trash?}}'**
  String trayConfirmTitle(int count);

  /// No description provided for @trayConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'This is {size}. The system asks you to confirm, then keeps the items in its trash for a while, where you can still restore them. Space returns when the system trash is emptied.'**
  String trayConfirmMessage(String size);

  /// No description provided for @trayConfirmRequests.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{The system will ask you once.} other{The system will ask you {count} times, once for each part of the tray.}}'**
  String trayConfirmRequests(int count);

  /// No description provided for @trayConfirm.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get trayConfirm;

  /// No description provided for @trayCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get trayCancel;

  /// No description provided for @resultAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Moved to the system trash'**
  String get resultAllTitle;

  /// No description provided for @resultSomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Some items were moved'**
  String get resultSomeTitle;

  /// No description provided for @resultCancelledTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing was moved'**
  String get resultCancelledTitle;

  /// No description provided for @resultFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'The system could not move the items'**
  String get resultFailedTitle;

  /// No description provided for @resultRemoved.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item moved. {size} returns when the system trash is emptied, and you can restore the item from there until then.} other{{count} items moved. {size} returns when the system trash is emptied, and you can restore the items from there until then.}}'**
  String resultRemoved(int count, String size);

  /// No description provided for @resultStillPresent.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item is still in your library and is back in the tray.} other{{count} items are still in your library and are back in the tray.}}'**
  String resultStillPresent(int count);

  /// No description provided for @resultDropped.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item was no longer in your library.} other{{count} items were no longer in your library.}}'**
  String resultDropped(int count);

  /// No description provided for @resultUnchanged.
  ///
  /// In en, this message translates to:
  /// **'Your tray is as it was.'**
  String get resultUnchanged;

  /// No description provided for @resultDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get resultDone;

  /// No description provided for @reviewEndTitle.
  ///
  /// In en, this message translates to:
  /// **'You reached the end of this queue'**
  String get reviewEndTitle;

  /// No description provided for @reviewEmptyQueueTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing to review here'**
  String get reviewEmptyQueueTitle;

  /// No description provided for @reviewEmptyQueueMessage.
  ///
  /// In en, this message translates to:
  /// **'This queue has no items left to review.'**
  String get reviewEmptyQueueMessage;

  /// No description provided for @reviewRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get reviewRetry;

  /// No description provided for @reviewFailureLocked.
  ///
  /// In en, this message translates to:
  /// **'Your review data could not be unlocked on this device.'**
  String get reviewFailureLocked;

  /// No description provided for @reviewFailureNewerData.
  ///
  /// In en, this message translates to:
  /// **'This data was saved by a newer version of Brick Clean. Update the app to open it.'**
  String get reviewFailureNewerData;

  /// No description provided for @reviewFailureSessionGone.
  ///
  /// In en, this message translates to:
  /// **'This review has ended. Start it again from the home screen.'**
  String get reviewFailureSessionGone;

  /// No description provided for @reviewFailureItemLocked.
  ///
  /// In en, this message translates to:
  /// **'This item is waiting for the system trash and cannot be changed yet.'**
  String get reviewFailureItemLocked;

  /// No description provided for @reviewFailureItemUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This item is no longer in your library.'**
  String get reviewFailureItemUnavailable;

  /// No description provided for @reviewFailureNothingToUndo.
  ///
  /// In en, this message translates to:
  /// **'There is nothing to undo.'**
  String get reviewFailureNothingToUndo;

  /// No description provided for @reviewFailureEmptyTray.
  ///
  /// In en, this message translates to:
  /// **'The tray is empty.'**
  String get reviewFailureEmptyTray;

  /// No description provided for @reviewFailureBatchPending.
  ///
  /// In en, this message translates to:
  /// **'A removal is still waiting to finish.'**
  String get reviewFailureBatchPending;

  /// No description provided for @reviewFailureUnexpected.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong ({code}).'**
  String reviewFailureUnexpected(String code);

  /// No description provided for @queueScreenCaptures.
  ///
  /// In en, this message translates to:
  /// **'Screen captures'**
  String get queueScreenCaptures;

  /// No description provided for @queueLargeVideos.
  ///
  /// In en, this message translates to:
  /// **'Large videos'**
  String get queueLargeVideos;

  /// No description provided for @queueIdentical.
  ///
  /// In en, this message translates to:
  /// **'Identical copies'**
  String get queueIdentical;

  /// No description provided for @easyWinsTitle.
  ///
  /// In en, this message translates to:
  /// **'Suggestions'**
  String get easyWinsTitle;

  /// No description provided for @easyWinsScreenCapturesDetail.
  ///
  /// In en, this message translates to:
  /// **'Screenshots, oldest first'**
  String get easyWinsScreenCapturesDetail;

  /// No description provided for @easyWinsLargeVideosDetail.
  ///
  /// In en, this message translates to:
  /// **'Videos of 100 MB or more, largest first'**
  String get easyWinsLargeVideosDetail;

  /// No description provided for @identicalExplain.
  ///
  /// In en, this message translates to:
  /// **'Finds photos and videos whose files are exactly the same. Only items stored on this device are read, and nothing is removed until you confirm the tray.'**
  String get identicalExplain;

  /// No description provided for @identicalScan.
  ///
  /// In en, this message translates to:
  /// **'Find identical copies'**
  String get identicalScan;

  /// No description provided for @identicalScanAgain.
  ///
  /// In en, this message translates to:
  /// **'Scan again'**
  String get identicalScanAgain;

  /// No description provided for @identicalScanning.
  ///
  /// In en, this message translates to:
  /// **'Comparing files'**
  String get identicalScanning;

  /// No description provided for @identicalProgress.
  ///
  /// In en, this message translates to:
  /// **'{finished} of {total}'**
  String identicalProgress(int finished, int total);

  /// No description provided for @identicalStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get identicalStop;

  /// No description provided for @identicalNone.
  ///
  /// In en, this message translates to:
  /// **'No identical copies found'**
  String get identicalNone;

  /// No description provided for @identicalNotScanned.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item not scanned yet} other{{count} items not scanned yet}}'**
  String identicalNotScanned(num count);

  /// No description provided for @identicalGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'{count} identical copies'**
  String identicalGroupTitle(int count);

  /// No description provided for @identicalGroupDetail.
  ///
  /// In en, this message translates to:
  /// **'Same bytes. Frees {size}'**
  String identicalGroupDetail(String size);

  /// No description provided for @queueLookAlike.
  ///
  /// In en, this message translates to:
  /// **'Look-alike photos'**
  String get queueLookAlike;

  /// No description provided for @queueScreenLookAlike.
  ///
  /// In en, this message translates to:
  /// **'Look-alike screenshots'**
  String get queueScreenLookAlike;

  /// No description provided for @queueVideoLookAlike.
  ///
  /// In en, this message translates to:
  /// **'Look-alike videos'**
  String get queueVideoLookAlike;

  /// No description provided for @queueSoftShots.
  ///
  /// In en, this message translates to:
  /// **'May be blurry'**
  String get queueSoftShots;

  /// No description provided for @lookAlikeExplain.
  ///
  /// In en, this message translates to:
  /// **'Photos taken within two minutes of each other that look nearly the same. The sharpest is suggested to keep. Nothing is marked until you apply a suggestion.'**
  String get lookAlikeExplain;

  /// No description provided for @screenLookAlikeExplain.
  ///
  /// In en, this message translates to:
  /// **'Screenshots of the same screen taken within a day. The newest is suggested to keep.'**
  String get screenLookAlikeExplain;

  /// No description provided for @videoLookAlikeExplain.
  ///
  /// In en, this message translates to:
  /// **'Videos of about the same length whose frames look nearly the same. The one with the largest picture is suggested to keep.'**
  String get videoLookAlikeExplain;

  /// No description provided for @softShotsExplain.
  ///
  /// In en, this message translates to:
  /// **'Photos that look much less sharp than the rest of your photos. They may be blurry; you decide one by one.'**
  String get softShotsExplain;

  /// No description provided for @lookAlikeScan.
  ///
  /// In en, this message translates to:
  /// **'Find look-alike photos'**
  String get lookAlikeScan;

  /// No description provided for @screenLookAlikeScan.
  ///
  /// In en, this message translates to:
  /// **'Find look-alike screenshots'**
  String get screenLookAlikeScan;

  /// No description provided for @videoLookAlikeScan.
  ///
  /// In en, this message translates to:
  /// **'Find look-alike videos'**
  String get videoLookAlikeScan;

  /// No description provided for @softShotsScan.
  ///
  /// In en, this message translates to:
  /// **'Find photos that may be blurry'**
  String get softShotsScan;

  /// No description provided for @previewScanning.
  ///
  /// In en, this message translates to:
  /// **'Comparing previews'**
  String get previewScanning;

  /// No description provided for @suggestionNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing found'**
  String get suggestionNone;

  /// No description provided for @softShotsOpen.
  ///
  /// In en, this message translates to:
  /// **'Review photos that may be blurry'**
  String get softShotsOpen;

  /// No description provided for @lookAlikeGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'{count} look-alike items'**
  String lookAlikeGroupTitle(int count);

  /// No description provided for @lookAlikeGroupDetail.
  ///
  /// In en, this message translates to:
  /// **'May show the same thing. Frees {size}'**
  String lookAlikeGroupDetail(String size);

  /// No description provided for @bestShotLabel.
  ///
  /// In en, this message translates to:
  /// **'Best shot, by sharpness only'**
  String get bestShotLabel;

  /// No description provided for @identicalKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get identicalKeep;

  /// No description provided for @identicalRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get identicalRemove;

  /// No description provided for @identicalMemberHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to switch between keep and remove'**
  String get identicalMemberHint;

  /// No description provided for @identicalApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get identicalApply;

  /// No description provided for @identicalHide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get identicalHide;

  /// No description provided for @identicalAdded.
  ///
  /// In en, this message translates to:
  /// **'Your choices were added to the tray'**
  String get identicalAdded;

  /// No description provided for @identicalOpenTray.
  ///
  /// In en, this message translates to:
  /// **'Open tray'**
  String get identicalOpenTray;

  /// No description provided for @easyWinsFailureScanRunning.
  ///
  /// In en, this message translates to:
  /// **'A scan is already running'**
  String get easyWinsFailureScanRunning;

  /// No description provided for @easyWinsFailureScanNotRun.
  ///
  /// In en, this message translates to:
  /// **'No scan has run yet'**
  String get easyWinsFailureScanNotRun;

  /// No description provided for @easyWinsFailureCancelled.
  ///
  /// In en, this message translates to:
  /// **'The scan was stopped'**
  String get easyWinsFailureCancelled;

  /// No description provided for @easyWinsFailureGroupGone.
  ///
  /// In en, this message translates to:
  /// **'This group changed, so the list was refreshed'**
  String get easyWinsFailureGroupGone;

  /// No description provided for @easyWinsFailureNeedsKeeper.
  ///
  /// In en, this message translates to:
  /// **'Keep at least one copy'**
  String get easyWinsFailureNeedsKeeper;

  /// No description provided for @queueThisDay.
  ///
  /// In en, this message translates to:
  /// **'On this day'**
  String get queueThisDay;

  /// No description provided for @queueAlbum.
  ///
  /// In en, this message translates to:
  /// **'Album'**
  String get queueAlbum;

  /// No description provided for @queueSetAside.
  ///
  /// In en, this message translates to:
  /// **'Set aside'**
  String get queueSetAside;

  /// No description provided for @queueAlbumsEntry.
  ///
  /// In en, this message translates to:
  /// **'Albums'**
  String get queueAlbumsEntry;

  /// No description provided for @monthsTitle.
  ///
  /// In en, this message translates to:
  /// **'By month'**
  String get monthsTitle;

  /// No description provided for @monthLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{All reviewed} =1{1 left to review} other{{count} left to review}}'**
  String monthLeft(int count);

  /// No description provided for @albumsTitle.
  ///
  /// In en, this message translates to:
  /// **'Albums'**
  String get albumsTitle;

  /// No description provided for @albumsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No albums'**
  String get albumsEmptyTitle;

  /// No description provided for @albumsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Albums you make in your photo library show up here.'**
  String get albumsEmptyMessage;

  /// No description provided for @albumsFailure.
  ///
  /// In en, this message translates to:
  /// **'The albums could not be read.'**
  String get albumsFailure;

  /// No description provided for @albumCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No items} =1{1 item} other{{count} items}}'**
  String albumCount(int count);

  /// No description provided for @reviewFailureAlbumGone.
  ///
  /// In en, this message translates to:
  /// **'This album no longer exists, so its review was closed.'**
  String get reviewFailureAlbumGone;

  /// No description provided for @reviewFailureTooManyItems.
  ///
  /// In en, this message translates to:
  /// **'Select at most 1,000 items at a time.'**
  String get reviewFailureTooManyItems;

  /// No description provided for @reviewFailureItemsLocked.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 selected item is waiting for removal, so nothing was changed.} other{{count} selected items are waiting for removal, so nothing was changed.}}'**
  String reviewFailureItemsLocked(int count);

  /// No description provided for @reviewShowGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get reviewShowGrid;

  /// No description provided for @reviewShowDeck.
  ///
  /// In en, this message translates to:
  /// **'One by one'**
  String get reviewShowDeck;

  /// No description provided for @gridSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get gridSelectAll;

  /// No description provided for @gridClearSelection.
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get gridClearSelection;

  /// No description provided for @gridSelected.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing selected} =1{1 selected} other{{count} selected}}'**
  String gridSelected(int count);

  /// No description provided for @gridItemLabel.
  ///
  /// In en, this message translates to:
  /// **'{kind}, {date}'**
  String gridItemLabel(String kind, String date);

  /// No description provided for @gridProtect.
  ///
  /// In en, this message translates to:
  /// **'Protect'**
  String get gridProtect;

  /// No description provided for @gridDropped.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item is no longer in the library and was left out.} other{{count} items are no longer in the library and were left out.}}'**
  String gridDropped(int count);

  /// No description provided for @protectLeftTray.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 protected item left the tray.} other{{count} protected items left the tray.}}'**
  String protectLeftTray(int count);

  /// No description provided for @reviewFavourite.
  ///
  /// In en, this message translates to:
  /// **'Favourite'**
  String get reviewFavourite;

  /// No description provided for @trayBatchSizeTitle.
  ///
  /// In en, this message translates to:
  /// **'How many to remove now'**
  String get trayBatchSizeTitle;

  /// No description provided for @trayBatchAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get trayBatchAll;

  /// No description provided for @trayBatchSizeOption.
  ///
  /// In en, this message translates to:
  /// **'{count}'**
  String trayBatchSizeOption(int count);

  /// No description provided for @trayBatchLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing stays in the tray} =1{1 item stays in the tray} other{{count} items stay in the tray}}'**
  String trayBatchLeft(int count);

  /// No description provided for @statsTitle.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statsTitle;

  /// No description provided for @statsEntry.
  ///
  /// In en, this message translates to:
  /// **'Statistics and export'**
  String get statsEntry;

  /// No description provided for @statsReviewed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item reviewed} other{{count} items reviewed}}'**
  String statsReviewed(int count);

  /// No description provided for @statsKeptSkipped.
  ///
  /// In en, this message translates to:
  /// **'{kept} kept, {skipped} set aside'**
  String statsKeptSkipped(int kept, int skipped);

  /// No description provided for @statsRemoved.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item moved to the system trash} other{{count} items moved to the system trash}}'**
  String statsRemoved(int count);

  /// No description provided for @statsFreed.
  ///
  /// In en, this message translates to:
  /// **'{size} moved to the system trash'**
  String statsFreed(String size);

  /// No description provided for @statsFreedDetail.
  ///
  /// In en, this message translates to:
  /// **'The space returns when the system trash is emptied'**
  String get statsFreedDetail;

  /// No description provided for @statsUnknownSize.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 removed item of unknown size} other{{count} removed items of unknown size}}'**
  String statsUnknownSize(int count);

  /// No description provided for @statsCurrentStreak.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No review days in a row right now} =1{1 review day in a row} other{{count} review days in a row}}'**
  String statsCurrentStreak(int count);

  /// No description provided for @statsLongestStreak.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No longest run yet} =1{Longest run: 1 day} other{Longest run: {count} days}}'**
  String statsLongestStreak(int count);

  /// No description provided for @statsSessionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get statsSessionsTitle;

  /// No description provided for @statsSession.
  ///
  /// In en, this message translates to:
  /// **'Session {number}'**
  String statsSession(int number);

  /// No description provided for @statsSessionDetail.
  ///
  /// In en, this message translates to:
  /// **'{reviewed} reviewed, {removed} removed, {size} moved to the system trash'**
  String statsSessionDetail(int reviewed, int removed, String size);

  /// No description provided for @statsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing reviewed yet'**
  String get statsEmptyTitle;

  /// No description provided for @statsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Figures appear here after your first review.'**
  String get statsEmptyMessage;

  /// No description provided for @exportTitle.
  ///
  /// In en, this message translates to:
  /// **'Your data'**
  String get exportTitle;

  /// No description provided for @exportExplain.
  ///
  /// In en, this message translates to:
  /// **'Save your review history as one JSON file in a place you choose. It holds decisions, sessions and totals, and no photos, file names or album names.'**
  String get exportExplain;

  /// No description provided for @exportAction.
  ///
  /// In en, this message translates to:
  /// **'Export my data'**
  String get exportAction;

  /// No description provided for @exportSaving.
  ///
  /// In en, this message translates to:
  /// **'Preparing the export'**
  String get exportSaving;

  /// No description provided for @exportSaved.
  ///
  /// In en, this message translates to:
  /// **'Your data was saved'**
  String get exportSaved;

  /// No description provided for @exportCancelled.
  ///
  /// In en, this message translates to:
  /// **'Nothing was saved'**
  String get exportCancelled;

  /// No description provided for @exportFailed.
  ///
  /// In en, this message translates to:
  /// **'The file could not be saved'**
  String get exportFailed;

  /// No description provided for @insightsFailureNotWritable.
  ///
  /// In en, this message translates to:
  /// **'The export could not be written'**
  String get insightsFailureNotWritable;

  /// No description provided for @statsConverted.
  ///
  /// In en, this message translates to:
  /// **'{size} returned by making items smaller'**
  String statsConverted(String size);

  /// No description provided for @statsTotal.
  ///
  /// In en, this message translates to:
  /// **'{size} in total'**
  String statsTotal(String size);

  /// No description provided for @trayCoveredFrames.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 burst frame left the tray because its whole burst is in it.} other{{count} burst frames left the tray because their whole burst is in it.}}'**
  String trayCoveredFrames(int count);

  /// No description provided for @toolCompressVideo.
  ///
  /// In en, this message translates to:
  /// **'Make smaller'**
  String get toolCompressVideo;

  /// No description provided for @toolPairedStill.
  ///
  /// In en, this message translates to:
  /// **'Keep the photo only'**
  String get toolPairedStill;

  /// No description provided for @toolBurstPicker.
  ///
  /// In en, this message translates to:
  /// **'Choose frames'**
  String get toolBurstPicker;

  /// No description provided for @convertVideoTitle.
  ///
  /// In en, this message translates to:
  /// **'Make this video smaller'**
  String get convertVideoTitle;

  /// No description provided for @convertStillTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep only the photo'**
  String get convertStillTitle;

  /// No description provided for @convertVideoStart.
  ///
  /// In en, this message translates to:
  /// **'Make a smaller copy'**
  String get convertVideoStart;

  /// No description provided for @convertStillStart.
  ///
  /// In en, this message translates to:
  /// **'Make a photo copy'**
  String get convertStillStart;

  /// No description provided for @convertNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get convertNotNow;

  /// No description provided for @convertClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get convertClose;

  /// No description provided for @convertPlanning.
  ///
  /// In en, this message translates to:
  /// **'Working out the new size'**
  String get convertPlanning;

  /// No description provided for @convertRunning.
  ///
  /// In en, this message translates to:
  /// **'Writing the new copy'**
  String get convertRunning;

  /// No description provided for @convertCancel.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get convertCancel;

  /// No description provided for @convertEstimateSizes.
  ///
  /// In en, this message translates to:
  /// **'About {after} instead of {before}'**
  String convertEstimateSizes(String before, String after);

  /// No description provided for @convertEstimateUnknown.
  ///
  /// In en, this message translates to:
  /// **'The new size is known once the copy is written'**
  String get convertEstimateUnknown;

  /// No description provided for @convertTrashNote.
  ///
  /// In en, this message translates to:
  /// **'The new copy is added to your library. The original then joins your tray and goes to the system trash only when you confirm it there.'**
  String get convertTrashNote;

  /// No description provided for @convertVideoMetadata.
  ///
  /// In en, this message translates to:
  /// **'The copy is made by your device\'s own encoder and keeps the capture time. Other details, such as location, carry over only as far as that encoder keeps them; nothing new is added.'**
  String get convertVideoMetadata;

  /// No description provided for @convertStillMetadata.
  ///
  /// In en, this message translates to:
  /// **'The copy is the photo part of the original and keeps the capture time. Other details carry over as the system keeps them; nothing new is added.'**
  String get convertStillMetadata;

  /// No description provided for @convertDone.
  ///
  /// In en, this message translates to:
  /// **'The new copy is in your library and the original is in your tray.'**
  String get convertDone;

  /// No description provided for @convertProtect.
  ///
  /// In en, this message translates to:
  /// **'Protect the new copy'**
  String get convertProtect;

  /// No description provided for @convertProtected.
  ///
  /// In en, this message translates to:
  /// **'The new copy is protected and stays out of every suggestion.'**
  String get convertProtected;

  /// No description provided for @convertProtectWhenSynced.
  ///
  /// In en, this message translates to:
  /// **'The new copy will be protected as soon as it appears in your library.'**
  String get convertProtectWhenSynced;

  /// No description provided for @convertProtectFailed.
  ///
  /// In en, this message translates to:
  /// **'The new copy could not be protected. Try again.'**
  String get convertProtectFailed;

  /// No description provided for @convertCancelled.
  ///
  /// In en, this message translates to:
  /// **'Stopped. Nothing was added and your original is unchanged.'**
  String get convertCancelled;

  /// No description provided for @convertFailed.
  ///
  /// In en, this message translates to:
  /// **'The copy could not be made. Your original is unchanged.'**
  String get convertFailed;

  /// No description provided for @convertRefusedNotOnDevice.
  ///
  /// In en, this message translates to:
  /// **'This item is not stored on this device, so it can\'t be converted.'**
  String get convertRefusedNotOnDevice;

  /// No description provided for @convertRefusedLittleToGain.
  ///
  /// In en, this message translates to:
  /// **'A smaller copy would save too little to be worth it.'**
  String get convertRefusedLittleToGain;

  /// No description provided for @convertRefusedWrongKind.
  ///
  /// In en, this message translates to:
  /// **'This item can\'t be converted this way.'**
  String get convertRefusedWrongKind;

  /// No description provided for @convertRefusedUnknownSize.
  ///
  /// In en, this message translates to:
  /// **'This video\'s size is unknown, so the saving can\'t be worked out.'**
  String get convertRefusedUnknownSize;

  /// No description provided for @convertRefusedNoSpace.
  ///
  /// In en, this message translates to:
  /// **'There is not enough free space on this device for the new copy.'**
  String get convertRefusedNoSpace;

  /// No description provided for @convertRefusedNotFound.
  ///
  /// In en, this message translates to:
  /// **'The new copy was not found in your library. Your original is unchanged.'**
  String get convertRefusedNotFound;

  /// No description provided for @convertRefusedNotSmaller.
  ///
  /// In en, this message translates to:
  /// **'The new copy is not smaller. Your original is unchanged.'**
  String get convertRefusedNotSmaller;

  /// No description provided for @burstTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose frames'**
  String get burstTitle;

  /// No description provided for @burstExplain.
  ///
  /// In en, this message translates to:
  /// **'The cover photo of this burst is always kept. Choose which other frames to keep; the rest join your tray.'**
  String get burstExplain;

  /// No description provided for @burstLoading.
  ///
  /// In en, this message translates to:
  /// **'Reading the frames'**
  String get burstLoading;

  /// No description provided for @burstBestShot.
  ///
  /// In en, this message translates to:
  /// **'Suggested best shot'**
  String get burstBestShot;

  /// No description provided for @burstUserPicked.
  ///
  /// In en, this message translates to:
  /// **'Picked before'**
  String get burstUserPicked;

  /// No description provided for @burstKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get burstKeep;

  /// No description provided for @burstRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get burstRemove;

  /// No description provided for @burstFrameLabel.
  ///
  /// In en, this message translates to:
  /// **'Frame {index}, {state}'**
  String burstFrameLabel(int index, String state);

  /// No description provided for @burstAccept.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Keep every frame} =1{Send 1 frame to the tray} other{Send {count} frames to the tray}}'**
  String burstAccept(int count);

  /// No description provided for @burstNoFrames.
  ///
  /// In en, this message translates to:
  /// **'This burst has no other frames on this device.'**
  String get burstNoFrames;

  /// No description provided for @burstUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The frames of this burst could not be read.'**
  String get burstUnavailable;

  /// No description provided for @burstDecidedRemove.
  ///
  /// In en, this message translates to:
  /// **'This whole burst is already marked remove, which removes every frame.'**
  String get burstDecidedRemove;

  /// No description provided for @burstSaved.
  ///
  /// In en, this message translates to:
  /// **'Your choice is saved.'**
  String get burstSaved;

  /// No description provided for @homeHeroLabel.
  ///
  /// In en, this message translates to:
  /// **'Space you\'ve cleared'**
  String get homeHeroLabel;

  /// No description provided for @homeHeroStart.
  ///
  /// In en, this message translates to:
  /// **'Start reviewing'**
  String get homeHeroStart;

  /// No description provided for @homeHeroEmpty.
  ///
  /// In en, this message translates to:
  /// **'Swipe through your library to clear space'**
  String get homeHeroEmpty;

  /// No description provided for @homeToolsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get homeToolsTitle;

  /// No description provided for @homeQuickWinsDetail.
  ///
  /// In en, this message translates to:
  /// **'Duplicates, screenshots, big videos'**
  String get homeQuickWinsDetail;

  /// No description provided for @homeInsightsDetail.
  ///
  /// In en, this message translates to:
  /// **'Streaks, sessions and export'**
  String get homeInsightsDetail;

  /// No description provided for @homeReviewDetail.
  ///
  /// In en, this message translates to:
  /// **'Pick where to start'**
  String get homeReviewDetail;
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
