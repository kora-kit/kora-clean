import 'dart:io';

import 'package:brick_clean/features/burst/domain/burst.dart';
import 'package:brick_clean/features/burst/domain/burst_repository.dart';
import 'package:brick_clean_media/brick_clean_media.dart';
import 'package:flutter/services.dart';

class PluginBurstFrameSource implements BurstFrameSource {
  const new();

  static const _media = BrickCleanMedia();

  @override
  Future<List<BurstFrameInfo>?> frames(String burstPlatformId) async {
    if (!Platform.isIOS) return null;
    try {
      final frames = await _media.burstFrames(burstPlatformId);
      return [
        for (final frame in frames)
          BurstFrameInfo(
            platformId: frame.platformId,
            userPicked: frame.userPicked,
            capturedAt: DateTime.fromMillisecondsSinceEpoch(
              frame.capturedAtMs,
              isUtc: true,
            ),
            width: frame.width,
            height: frame.height,
          ),
      ];
    } on PlatformException {
      return null;
    }
  }
}
