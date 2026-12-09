import 'dart:convert';

import 'package:brick_clean/features/burst/presentation/burst_controller.dart';

abstract final class BurstRoutes {
  static const path = '/burst/:session/:asset/:platform';

  static String of(BurstTarget target) =>
      '/burst/${target.sessionId}/${target.assetId}/'
      '${base64Url.encode(utf8.encode(target.platformId))}';

  static BurstTarget? decode(Map<String, String> parameters) {
    final session = parameters['session'];
    final asset = parameters['asset'];
    final platform = parameters['platform'];
    if (session == null || asset == null || platform == null) return null;
    try {
      final platformId = utf8.decode(base64Url.decode(platform));
      if (platformId.isEmpty) return null;
      return BurstTarget(
        sessionId: session,
        assetId: asset,
        platformId: platformId,
      );
    } on FormatException {
      return null;
    }
  }
}
