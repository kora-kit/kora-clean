import 'package:brick_clean/app/engine_providers.dart';
import 'package:brick_clean/features/burst/data/bridge_burst_repository.dart';
import 'package:brick_clean/features/burst/data/plugin_burst_frame_source.dart';
import 'package:brick_clean/features/burst/domain/burst_loader.dart';
import 'package:brick_clean/features/burst/domain/burst_repository.dart';
import 'package:brick_clean/features/easy_wins/data/easy_wins_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'burst_providers.g.dart';

@Riverpod(keepAlive: true)
BurstRepository burstRepository(Ref ref) =>
    BridgeBurstRepository(() => ref.read(cleanEngineProvider.future));

@Riverpod(keepAlive: true)
BurstFrameSource burstFrameSource(Ref ref) => const PluginBurstFrameSource();

@Riverpod(keepAlive: true)
BurstLoader burstLoader(Ref ref) => BurstLoader(
  ref.watch(burstFrameSourceProvider),
  ref.watch(mediaReaderProvider),
  ref.watch(burstRepositoryProvider),
);
