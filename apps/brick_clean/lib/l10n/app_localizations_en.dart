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

  @override
  String get pendingCommitMessage =>
      'A removal is waiting to finish. It will finish when Brick Clean can see your photos again.';

  @override
  String get reviewQueuesTitle => 'Review one by one';

  @override
  String get queueNewest => 'Newest first';

  @override
  String get queueOldest => 'Oldest first';

  @override
  String get queueLargest => 'Largest first';

  @override
  String get queueThisMonth => 'This month';

  @override
  String queueMonth(DateTime month) {
    final intl.DateFormat monthDateFormat = intl.DateFormat.yMMMM(localeName);
    final String monthString = monthDateFormat.format(month);

    return '$monthString';
  }

  @override
  String get filterAll => 'Everything';

  @override
  String get filterPhotos => 'Photos';

  @override
  String get filterVideos => 'Videos';

  @override
  String get reviewFilterLabel => 'Show';

  @override
  String get decisionKeep => 'Keep';

  @override
  String get decisionRemove => 'Remove';

  @override
  String get decisionSkip => 'Skip';

  @override
  String get reviewUndo => 'Undo';

  @override
  String get kindPhoto => 'Photo';

  @override
  String get kindVideo => 'Video';

  @override
  String reviewCardLabel(String kind, String date) {
    return '$kind from $date';
  }

  @override
  String get reviewNotOnDevice => 'Not on this device';

  @override
  String reviewCompound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parts',
      one: '1 part',
    );
    return '$_temp0';
  }

  @override
  String sizeKilobytes(double value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String valueString = valueNumberFormat.format(value);

    return '$valueString KB';
  }

  @override
  String sizeMegabytes(double value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String valueString = valueNumberFormat.format(value);

    return '$valueString MB';
  }

  @override
  String sizeGigabytes(double value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String valueString = valueNumberFormat.format(value);

    return '$valueString GB';
  }

  @override
  String sizeAtLeast(String size) {
    return 'at least $size';
  }

  @override
  String get sizeUnknown => 'size unknown';

  @override
  String reviewProgress(int reviewed, int left) {
    return '$reviewed reviewed, $left left';
  }

  @override
  String trayEntry(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tray: $count items, $size',
      one: 'Tray: 1 item, $size',
      zero: 'Tray is empty',
    );
    return '$_temp0';
  }

  @override
  String get trayOpen => 'Open tray';

  @override
  String get trayTitle => 'Removal tray';

  @override
  String trayUnavailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items are no longer in your library and were left out.',
      one: '1 item is no longer in your library and was left out.',
    );
    return '$_temp0';
  }

  @override
  String get trayEmptyTitle => 'Your tray is empty';

  @override
  String get trayEmptyMessage =>
      'Items you mark for removal wait here until you move them to the system trash.';

  @override
  String get trayKeep => 'Keep';

  @override
  String get trayUndecide => 'Review again';

  @override
  String trayCommit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Move $count items to the system trash',
      one: 'Move 1 item to the system trash',
    );
    return '$_temp0';
  }

  @override
  String trayConfirmTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Move $count items to the system trash?',
      one: 'Move 1 item to the system trash?',
    );
    return '$_temp0';
  }

  @override
  String trayConfirmMessage(String size) {
    return 'This is $size. The system asks you to confirm, then keeps the items in its trash for a while, where you can still restore them. Space returns when the system trash is emptied.';
  }

  @override
  String trayConfirmRequests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'The system will ask you $count times, once for each part of the tray.',
      one: 'The system will ask you once.',
    );
    return '$_temp0';
  }

  @override
  String get trayConfirm => 'Continue';

  @override
  String get trayCancel => 'Cancel';

  @override
  String get resultAllTitle => 'Moved to the system trash';

  @override
  String get resultSomeTitle => 'Some items were moved';

  @override
  String get resultCancelledTitle => 'Nothing was moved';

  @override
  String get resultFailedTitle => 'The system could not move the items';

  @override
  String resultRemoved(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items moved. $size returns when the system trash is emptied, and you can restore the items from there until then.',
      one:
          '1 item moved. $size returns when the system trash is emptied, and you can restore the item from there until then.',
    );
    return '$_temp0';
  }

  @override
  String resultStillPresent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items are still in your library and are back in the tray.',
      one: '1 item is still in your library and is back in the tray.',
    );
    return '$_temp0';
  }

  @override
  String resultDropped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items were no longer in your library.',
      one: '1 item was no longer in your library.',
    );
    return '$_temp0';
  }

  @override
  String get resultUnchanged => 'Your tray is as it was.';

  @override
  String get resultDone => 'Done';

  @override
  String get reviewEndTitle => 'You reached the end of this queue';

  @override
  String get reviewEmptyQueueTitle => 'Nothing to review here';

  @override
  String get reviewEmptyQueueMessage =>
      'This queue has no items left to review.';

  @override
  String get reviewRetry => 'Try again';

  @override
  String get reviewFailureLocked =>
      'Your review data could not be unlocked on this device.';

  @override
  String get reviewFailureNewerData =>
      'This data was saved by a newer version of Brick Clean. Update the app to open it.';

  @override
  String get reviewFailureSessionGone =>
      'This review has ended. Start it again from the home screen.';

  @override
  String get reviewFailureItemLocked =>
      'This item is waiting for the system trash and cannot be changed yet.';

  @override
  String get reviewFailureItemUnavailable =>
      'This item is no longer in your library.';

  @override
  String get reviewFailureNothingToUndo => 'There is nothing to undo.';

  @override
  String get reviewFailureEmptyTray => 'The tray is empty.';

  @override
  String get reviewFailureBatchPending =>
      'A removal is still waiting to finish.';

  @override
  String reviewFailureUnexpected(String code) {
    return 'Something went wrong ($code).';
  }

  @override
  String get queueScreenCaptures => 'Screen captures';

  @override
  String get queueLargeVideos => 'Large videos';

  @override
  String get queueIdentical => 'Identical copies';

  @override
  String get easyWinsTitle => 'Suggestions';

  @override
  String get easyWinsScreenCapturesDetail => 'Screenshots, oldest first';

  @override
  String get easyWinsLargeVideosDetail =>
      'Videos of 100 MB or more, largest first';

  @override
  String get identicalExplain =>
      'Finds photos and videos whose files are exactly the same. Only items stored on this device are read, and nothing is removed until you confirm the tray.';

  @override
  String get identicalScan => 'Find identical copies';

  @override
  String get identicalScanAgain => 'Scan again';

  @override
  String get identicalScanning => 'Comparing files';

  @override
  String identicalProgress(int finished, int total) {
    return '$finished of $total';
  }

  @override
  String get identicalStop => 'Stop';

  @override
  String get identicalNone => 'No identical copies found';

  @override
  String identicalNotScanned(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString items not scanned yet',
      one: '1 item not scanned yet',
    );
    return '$_temp0';
  }

  @override
  String identicalGroupTitle(int count) {
    return '$count identical copies';
  }

  @override
  String identicalGroupDetail(String size) {
    return 'Same bytes. Frees $size';
  }

  @override
  String get queueLookAlike => 'Look-alike photos';

  @override
  String get queueScreenLookAlike => 'Look-alike screenshots';

  @override
  String get queueVideoLookAlike => 'Look-alike videos';

  @override
  String get queueSoftShots => 'May be blurry';

  @override
  String get lookAlikeExplain =>
      'Photos taken within two minutes of each other that look nearly the same. The sharpest is suggested to keep. Nothing is marked until you apply a suggestion.';

  @override
  String get screenLookAlikeExplain =>
      'Screenshots of the same screen taken within a day. The newest is suggested to keep.';

  @override
  String get videoLookAlikeExplain =>
      'Videos of about the same length whose frames look nearly the same. The one with the largest picture is suggested to keep.';

  @override
  String get softShotsExplain =>
      'Photos that look much less sharp than the rest of your photos. They may be blurry; you decide one by one.';

  @override
  String get lookAlikeScan => 'Find look-alike photos';

  @override
  String get screenLookAlikeScan => 'Find look-alike screenshots';

  @override
  String get videoLookAlikeScan => 'Find look-alike videos';

  @override
  String get softShotsScan => 'Find photos that may be blurry';

  @override
  String get previewScanning => 'Comparing previews';

  @override
  String get suggestionNone => 'Nothing found';

  @override
  String get softShotsOpen => 'Review photos that may be blurry';

  @override
  String lookAlikeGroupTitle(int count) {
    return '$count look-alike items';
  }

  @override
  String lookAlikeGroupDetail(String size) {
    return 'May show the same thing. Frees $size';
  }

  @override
  String get bestShotLabel => 'Best shot, by sharpness only';

  @override
  String get identicalKeep => 'Keep';

  @override
  String get identicalRemove => 'Remove';

  @override
  String get identicalMemberHint => 'Tap to switch between keep and remove';

  @override
  String get identicalApply => 'Apply';

  @override
  String get identicalHide => 'Hide';

  @override
  String get identicalAdded => 'Your choices were added to the tray';

  @override
  String get identicalOpenTray => 'Open tray';

  @override
  String get easyWinsFailureScanRunning => 'A scan is already running';

  @override
  String get easyWinsFailureScanNotRun => 'No scan has run yet';

  @override
  String get easyWinsFailureCancelled => 'The scan was stopped';

  @override
  String get easyWinsFailureGroupGone =>
      'This group changed, so the list was refreshed';

  @override
  String get easyWinsFailureNeedsKeeper => 'Keep at least one copy';

  @override
  String get queueThisDay => 'On this day';

  @override
  String get queueAlbum => 'Album';

  @override
  String get queueSetAside => 'Set aside';

  @override
  String get queueAlbumsEntry => 'Albums';

  @override
  String get monthsTitle => 'By month';

  @override
  String monthLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count left to review',
      one: '1 left to review',
      zero: 'All reviewed',
    );
    return '$_temp0';
  }

  @override
  String get albumsTitle => 'Albums';

  @override
  String get albumsEmptyTitle => 'No albums';

  @override
  String get albumsEmptyMessage =>
      'Albums you make in your photo library show up here.';

  @override
  String get albumsFailure => 'The albums could not be read.';

  @override
  String albumCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get reviewFailureAlbumGone =>
      'This album no longer exists, so its review was closed.';

  @override
  String get reviewFailureTooManyItems =>
      'Select at most 1,000 items at a time.';

  @override
  String reviewFailureItemsLocked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count selected items are waiting for removal, so nothing was changed.',
      one: '1 selected item is waiting for removal, so nothing was changed.',
    );
    return '$_temp0';
  }

  @override
  String get reviewShowGrid => 'Grid';

  @override
  String get reviewShowDeck => 'One by one';

  @override
  String get gridSelectAll => 'Select all';

  @override
  String get gridClearSelection => 'Clear selection';

  @override
  String gridSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selected',
      one: '1 selected',
      zero: 'Nothing selected',
    );
    return '$_temp0';
  }

  @override
  String gridItemLabel(String kind, String date) {
    return '$kind, $date';
  }

  @override
  String get gridProtect => 'Protect';

  @override
  String gridDropped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items are no longer in the library and were left out.',
      one: '1 item is no longer in the library and was left out.',
    );
    return '$_temp0';
  }

  @override
  String protectLeftTray(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count protected items left the tray.',
      one: '1 protected item left the tray.',
    );
    return '$_temp0';
  }

  @override
  String get reviewFavourite => 'Favourite';

  @override
  String get trayBatchSizeTitle => 'How many to remove now';

  @override
  String get trayBatchAll => 'All';

  @override
  String trayBatchSizeOption(int count) {
    return '$count';
  }

  @override
  String trayBatchLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items stay in the tray',
      one: '1 item stays in the tray',
      zero: 'Nothing stays in the tray',
    );
    return '$_temp0';
  }

  @override
  String get statsTitle => 'Statistics';

  @override
  String get statsEntry => 'Statistics and export';

  @override
  String statsReviewed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items reviewed',
      one: '1 item reviewed',
    );
    return '$_temp0';
  }

  @override
  String statsKeptSkipped(int kept, int skipped) {
    return '$kept kept, $skipped set aside';
  }

  @override
  String statsRemoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items moved to the system trash',
      one: '1 item moved to the system trash',
    );
    return '$_temp0';
  }

  @override
  String statsFreed(String size) {
    return '$size moved to the system trash';
  }

  @override
  String get statsFreedDetail =>
      'The space returns when the system trash is emptied';

  @override
  String statsUnknownSize(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count removed items of unknown size',
      one: '1 removed item of unknown size',
    );
    return '$_temp0';
  }

  @override
  String statsCurrentStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count review days in a row',
      one: '1 review day in a row',
      zero: 'No review days in a row right now',
    );
    return '$_temp0';
  }

  @override
  String statsLongestStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Longest run: $count days',
      one: 'Longest run: 1 day',
      zero: 'No longest run yet',
    );
    return '$_temp0';
  }

  @override
  String get statsSessionsTitle => 'Sessions';

  @override
  String statsSession(int number) {
    return 'Session $number';
  }

  @override
  String statsSessionDetail(int reviewed, int removed, String size) {
    return '$reviewed reviewed, $removed removed, $size moved to the system trash';
  }

  @override
  String get statsEmptyTitle => 'Nothing reviewed yet';

  @override
  String get statsEmptyMessage =>
      'Figures appear here after your first review.';

  @override
  String get exportTitle => 'Your data';

  @override
  String get exportExplain =>
      'Save your review history as one JSON file in a place you choose. It holds decisions, sessions and totals, and no photos, file names or album names.';

  @override
  String get exportAction => 'Export my data';

  @override
  String get exportSaving => 'Preparing the export';

  @override
  String get exportSaved => 'Your data was saved';

  @override
  String get exportCancelled => 'Nothing was saved';

  @override
  String get exportFailed => 'The file could not be saved';

  @override
  String get insightsFailureNotWritable => 'The export could not be written';

  @override
  String statsConverted(String size) {
    return '$size returned by making items smaller';
  }

  @override
  String statsTotal(String size) {
    return '$size in total';
  }

  @override
  String trayCoveredFrames(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count burst frames left the tray because their whole burst is in it.',
      one: '1 burst frame left the tray because its whole burst is in it.',
    );
    return '$_temp0';
  }

  @override
  String get toolCompressVideo => 'Make smaller';

  @override
  String get toolPairedStill => 'Keep the photo only';

  @override
  String get toolBurstPicker => 'Choose frames';

  @override
  String get convertVideoTitle => 'Make this video smaller';

  @override
  String get convertStillTitle => 'Keep only the photo';

  @override
  String get convertVideoStart => 'Make a smaller copy';

  @override
  String get convertStillStart => 'Make a photo copy';

  @override
  String get convertNotNow => 'Not now';

  @override
  String get convertClose => 'Close';

  @override
  String get convertPlanning => 'Working out the new size';

  @override
  String get convertRunning => 'Writing the new copy';

  @override
  String get convertCancel => 'Stop';

  @override
  String convertEstimateSizes(String before, String after) {
    return 'About $after instead of $before';
  }

  @override
  String get convertEstimateUnknown =>
      'The new size is known once the copy is written';

  @override
  String get convertTrashNote =>
      'The new copy is added to your library. The original then joins your tray and goes to the system trash only when you confirm it there.';

  @override
  String get convertVideoMetadata =>
      'The copy is made by your device\'s own encoder and keeps the capture time. Other details, such as location, carry over only as far as that encoder keeps them; nothing new is added.';

  @override
  String get convertStillMetadata =>
      'The copy is the photo part of the original and keeps the capture time. Other details carry over as the system keeps them; nothing new is added.';

  @override
  String get convertDone =>
      'The new copy is in your library and the original is in your tray.';

  @override
  String get convertProtect => 'Protect the new copy';

  @override
  String get convertProtected =>
      'The new copy is protected and stays out of every suggestion.';

  @override
  String get convertProtectWhenSynced =>
      'The new copy will be protected as soon as it appears in your library.';

  @override
  String get convertProtectFailed =>
      'The new copy could not be protected. Try again.';

  @override
  String get convertCancelled =>
      'Stopped. Nothing was added and your original is unchanged.';

  @override
  String get convertFailed =>
      'The copy could not be made. Your original is unchanged.';

  @override
  String get convertRefusedNotOnDevice =>
      'This item is not stored on this device, so it can\'t be converted.';

  @override
  String get convertRefusedLittleToGain =>
      'A smaller copy would save too little to be worth it.';

  @override
  String get convertRefusedWrongKind =>
      'This item can\'t be converted this way.';

  @override
  String get convertRefusedUnknownSize =>
      'This video\'s size is unknown, so the saving can\'t be worked out.';

  @override
  String get convertRefusedNoSpace =>
      'There is not enough free space on this device for the new copy.';

  @override
  String get convertRefusedNotFound =>
      'The new copy was not found in your library. Your original is unchanged.';

  @override
  String get convertRefusedNotSmaller =>
      'The new copy is not smaller. Your original is unchanged.';

  @override
  String get burstTitle => 'Choose frames';

  @override
  String get burstExplain =>
      'The cover photo of this burst is always kept. Choose which other frames to keep; the rest join your tray.';

  @override
  String get burstLoading => 'Reading the frames';

  @override
  String get burstBestShot => 'Suggested best shot';

  @override
  String get burstUserPicked => 'Picked before';

  @override
  String get burstKeep => 'Keep';

  @override
  String get burstRemove => 'Remove';

  @override
  String burstFrameLabel(int index, String state) {
    return 'Frame $index, $state';
  }

  @override
  String burstAccept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Send $count frames to the tray',
      one: 'Send 1 frame to the tray',
      zero: 'Keep every frame',
    );
    return '$_temp0';
  }

  @override
  String get burstNoFrames => 'This burst has no other frames on this device.';

  @override
  String get burstUnavailable => 'The frames of this burst could not be read.';

  @override
  String get burstDecidedRemove =>
      'This whole burst is already marked remove, which removes every frame.';

  @override
  String get burstSaved => 'Your choice is saved.';

  @override
  String get homeHeroLabel => 'Space you\'ve cleared';

  @override
  String get homeHeroStart => 'Start reviewing';

  @override
  String get homeHeroEmpty => 'Swipe through your library to clear space';

  @override
  String get homeToolsTitle => 'Tools';

  @override
  String get homeQuickWinsDetail => 'Duplicates, screenshots, big videos';

  @override
  String get homeInsightsDetail => 'Streaks, sessions and export';

  @override
  String get homeReviewDetail => 'Pick where to start';
}
