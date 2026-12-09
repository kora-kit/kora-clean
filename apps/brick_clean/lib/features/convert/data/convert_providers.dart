import 'dart:io';

import 'package:brick_clean/app/engine_providers.dart';
import 'package:brick_clean/features/convert/data/bridge_conversion_repository.dart';
import 'package:brick_clean/features/convert/data/plugin_media_converter.dart';
import 'package:brick_clean/features/convert/domain/conversion_repository.dart';
import 'package:brick_clean/features/convert/domain/conversion_runner.dart';
import 'package:brick_clean/features/convert/domain/media_converter.dart';
import 'package:brick_clean/features/convert/domain/media_tools.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'convert_providers.g.dart';

@Riverpod(keepAlive: true)
ConversionRepository conversionRepository(Ref ref) =>
    BridgeConversionRepository(() => ref.read(cleanEngineProvider.future));

@Riverpod(keepAlive: true)
MediaConverter mediaConverter(Ref ref) => const PluginMediaConverter();

@Riverpod(keepAlive: true)
ConversionRunner conversionRunner(Ref ref) => ConversionRunner(
  ref.watch(conversionRepositoryProvider),
  ref.watch(mediaConverterProvider),
);

@Riverpod(keepAlive: true)
MediaTools mediaTools(Ref ref) => MediaTools(
  compressVideo: Platform.isAndroid || Platform.isIOS,
  pairedStill: Platform.isIOS,
  burstPicker: Platform.isIOS,
);
