import 'package:flutter/services.dart';

final class WrittenItem {
  const new({required this.platformId, required this.byteSize});

  final String platformId;
  final int byteSize;
}

final class NativeBurstFrame {
  const new({
    required this.platformId,
    required this.userPicked,
    required this.capturedAtMs,
    required this.width,
    required this.height,
  });

  final String platformId;
  final bool userPicked;
  final int capturedAtMs;
  final int width;
  final int height;
}

final class BrickCleanMedia {
  const new();

  static const _channel = MethodChannel('dev.brick.brick_clean_media');
  static const _progress = EventChannel('dev.brick.brick_clean_media/progress');

  Future<Uint8List?> videoFrame(
    String platformId, {
    required int percent,
    required int maxSide,
  }) => _channel.invokeMethod<Uint8List>('videoFrame', {
    'id': platformId,
    'percent': percent,
    'maxSide': maxSide,
  });

  Future<List<NativeBurstFrame>> burstFrames(String platformId) async {
    final frames = await _channel.invokeListMethod<Object?>('burstFrames', {
      'id': platformId,
    });
    return [
      for (final frame in frames ?? const <Object?>[])
        if (frame case {
          'id': final String id,
          'picked': final bool picked,
          'capturedAtMs': final int capturedAtMs,
          'width': final int width,
          'height': final int height,
        })
          NativeBurstFrame(
            platformId: id,
            userPicked: picked,
            capturedAtMs: capturedAtMs,
            width: width,
            height: height,
          ),
    ];
  }

  Future<int?> freeSpace() => _channel.invokeMethod<int>('freeSpace');

  Future<WrittenItem?> compressVideo(
    String platformId, {
    required int bitrate,
    required int shortSide,
  }) => _written('compressVideo', {
    'id': platformId,
    'bitrate': bitrate,
    'shortSide': shortSide,
  });

  Future<WrittenItem?> pairedStill(String platformId) =>
      _written('pairedStill', {'id': platformId});

  Future<void> cancelConversion() =>
      _channel.invokeMethod<void>('cancelConversion');

  Stream<double> get progress => _progress.receiveBroadcastStream().map(
    (value) => value is num ? value.toDouble() : 0,
  );

  Future<WrittenItem?> _written(String method, Map<String, Object> args) async {
    final written = await _channel.invokeMapMethod<String, Object?>(
      method,
      args,
    );
    final id = written?['id'];
    final size = written?['size'];
    if (id is! String || size is! int) return null;
    return WrittenItem(platformId: id, byteSize: size);
  }
}
