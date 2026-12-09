import 'package:brick_clean/features/convert/domain/conversion.dart';
import 'package:brick_clean/features/convert/domain/conversion_failure.dart';
import 'package:brick_clean/features/review/presentation/review_text.dart';
import 'package:brick_clean/l10n/app_localizations.dart';

extension ConvertText on AppLocalizations {
  String convertTitle(ConversionKind kind) => switch (kind) {
    ConversionKind.videoCompression => convertVideoTitle,
    ConversionKind.pairedStill => convertStillTitle,
  };

  String convertStart(ConversionKind kind) => switch (kind) {
    ConversionKind.videoCompression => convertVideoStart,
    ConversionKind.pairedStill => convertStillStart,
  };

  String convertMetadataNote(ConversionKind kind) => switch (kind) {
    ConversionKind.videoCompression => convertVideoMetadata,
    ConversionKind.pairedStill => convertStillMetadata,
  };

  String convertEstimate(ConversionPlan plan) {
    final estimate = plan.estimatedSize;
    final original = plan.originalSize;
    if (estimate == null) return convertEstimateUnknown;
    return convertEstimateSizes(itemSize(original), itemSize(estimate));
  }

  String convertProtection(NewItemProtection protection) =>
      switch (protection) {
        NewItemProtection.protected => convertProtected,
        NewItemProtection.whenSynced => convertProtectWhenSynced,
      };

  String conversionFailure(ConversionFailure? failure) => switch (failure) {
    ConversionRefused(:final reason) => switch (reason) {
      ConversionRefusal.notOnDevice => convertRefusedNotOnDevice,
      ConversionRefusal.littleToGain => convertRefusedLittleToGain,
      ConversionRefusal.wrongKind => convertRefusedWrongKind,
      ConversionRefusal.unknownSize => convertRefusedUnknownSize,
      ConversionRefusal.notEnoughSpace => convertRefusedNoSpace,
      ConversionRefusal.newItemNotFound => convertRefusedNotFound,
      ConversionRefusal.notSmaller => convertRefusedNotSmaller,
      ConversionRefusal.itemUnavailable => reviewFailureItemUnavailable,
      ConversionRefusal.itemInBatch => reviewFailureItemLocked,
      ConversionRefusal.cancelled => convertCancelled,
      ConversionRefusal.failed => convertFailed,
    },
    ConversionUnexpected(:final code) => reviewFailureUnexpected(code),
    null => convertFailed,
  };
}
