import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/burst/domain/burst.dart';
import 'package:brick_clean/features/burst/domain/burst_failure.dart';
import 'package:brick_clean/features/burst/domain/burst_repository.dart';

class MemoryBurstFrameSource implements BurstFrameSource {
  const new(this.bursts);

  final Map<String, List<BurstFrameInfo>> bursts;

  @override
  Future<List<BurstFrameInfo>?> frames(String burstPlatformId) async =>
      bursts[burstPlatformId];
}

class MemoryBurstRepository implements BurstRepository {
  new({this.picker, this.failure});

  final BurstPickerData? picker;
  final BurstFailure? failure;
  final List<List<BurstFrameSample>> opened = [];
  final List<List<String>> resolved = [];

  @override
  BurstResult<BurstPickerData> open({
    required String sessionId,
    required String burstAssetId,
    required List<BurstFrameSample> frames,
  }) async {
    opened.add(frames);
    final refused = failure;
    if (refused != null) return Err(refused);
    return Ok(picker!);
  }

  @override
  BurstResult<int> resolve({
    required String sessionId,
    required String burstAssetId,
    required List<String> remove,
  }) async {
    resolved.add(remove);
    return Ok(remove.length);
  }
}
