import 'package:brick_clean/features/burst/data/burst_providers.dart';
import 'package:brick_clean/features/burst/data/memory_burst.dart';
import 'package:brick_clean/features/convert/data/convert_providers.dart';
import 'package:brick_clean/features/convert/data/memory_conversion_repository.dart';
import 'package:brick_clean/features/convert/data/memory_media_converter.dart';
import 'package:brick_clean/features/convert/domain/media_tools.dart';
import 'package:flutter_riverpod/misc.dart';

const noTools = MediaTools(
  compressVideo: false,
  pairedStill: false,
  burstPicker: false,
);

const allTools = MediaTools(
  compressVideo: true,
  pairedStill: true,
  burstPicker: true,
);

List<Override> convertOverrides({
  MediaTools tools = noTools,
  MemoryConversionRepository? repository,
  MemoryMediaConverter? converter,
  MemoryBurstRepository? bursts,
  MemoryBurstFrameSource? frames,
}) => [
  mediaToolsProvider.overrideWithValue(tools),
  conversionRepositoryProvider.overrideWithValue(
    repository ?? MemoryConversionRepository(),
  ),
  mediaConverterProvider.overrideWithValue(converter ?? MemoryMediaConverter()),
  burstRepositoryProvider.overrideWithValue(bursts ?? MemoryBurstRepository()),
  burstFrameSourceProvider.overrideWithValue(
    frames ?? const MemoryBurstFrameSource({}),
  ),
];
