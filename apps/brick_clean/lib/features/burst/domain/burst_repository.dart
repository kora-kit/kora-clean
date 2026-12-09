import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/burst/domain/burst.dart';
import 'package:brick_clean/features/burst/domain/burst_failure.dart';

typedef BurstResult<T> = Future<Result<T, BurstFailure>>;

abstract interface class BurstRepository {
  BurstResult<BurstPickerData> open({
    required String sessionId,
    required String burstAssetId,
    required List<BurstFrameSample> frames,
  });

  BurstResult<int> resolve({
    required String sessionId,
    required String burstAssetId,
    required List<String> remove,
  });
}

abstract interface class BurstFrameSource {
  Future<List<BurstFrameInfo>?> frames(String burstPlatformId);
}
