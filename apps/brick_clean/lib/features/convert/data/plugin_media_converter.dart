import 'package:brick_clean/features/convert/domain/conversion.dart';
import 'package:brick_clean/features/convert/domain/media_converter.dart';
import 'package:brick_clean_media/brick_clean_media.dart';
import 'package:flutter/services.dart';
import 'package:photo_manager/photo_manager.dart';

class PluginMediaConverter implements MediaConverter {
  const new();

  static const _media = BrickCleanMedia();

  @override
  Future<int?> freeSpace() async {
    try {
      return await _media.freeSpace();
    } on PlatformException {
      return null;
    }
  }

  @override
  Future<ConverterOutcome> convert(
    String platformId,
    ConversionPlan plan,
  ) async {
    try {
      final written = switch (plan.kind) {
        ConversionKind.videoCompression => await _media.compressVideo(
          platformId,
          bitrate: plan.videoBitrate,
          shortSide: plan.shortSide,
        ),
        ConversionKind.pairedStill => await _media.pairedStill(platformId),
      };
      if (written == null) return const ConverterRefused('failed');
      return ConverterWritten(
        platformId: written.platformId,
        byteSize: written.byteSize,
      );
    } on PlatformException catch (error) {
      return ConverterRefused(error.code);
    } on MissingPluginException {
      return const ConverterRefused('not_supported');
    }
  }

  @override
  Stream<double> get progress => _media.progress;

  @override
  Future<void> cancel() => _media.cancelConversion();

  @override
  Future<int?> librarySize(String platformId) async {
    final entity = await AssetEntity.fromId(platformId);
    if (entity == null) return null;
    final size = await entity.fileSize;
    return size > 0 ? size : null;
  }
}
