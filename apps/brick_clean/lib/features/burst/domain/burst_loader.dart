import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/burst/domain/burst.dart';
import 'package:brick_clean/features/burst/domain/burst_failure.dart';
import 'package:brick_clean/features/burst/domain/burst_repository.dart';
import 'package:brick_clean/features/easy_wins/domain/media_reader.dart';
import 'package:brick_clean/features/easy_wins/domain/scan.dart';

class BurstLoader {
  const new(this._source, this._reader, this._repository);

  final BurstFrameSource _source;
  final MediaReader _reader;
  final BurstRepository _repository;

  BurstResult<BurstPickerData> load({
    required String sessionId,
    required String burstAssetId,
    required String burstPlatformId,
  }) async {
    final frames = await _source.frames(burstPlatformId);
    if (frames == null) {
      return const Err(BurstRefused(BurstRefusal.unreadable));
    }
    final samples = [
      for (final frame in frames)
        BurstFrameSample(frame, await _preview(frame.platformId)),
    ];
    return await _repository.open(
      sessionId: sessionId,
      burstAssetId: burstAssetId,
      frames: samples,
    );
  }

  Future<PreviewPixels?> _preview(String platformId) async {
    try {
      return await _reader.preview(platformId, frame: 0);
    } on MediaReadException {
      return null;
    }
  }
}
