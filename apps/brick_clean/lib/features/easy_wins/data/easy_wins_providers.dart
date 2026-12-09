import 'package:brick_clean/app/engine_providers.dart';
import 'package:brick_clean/features/easy_wins/data/bridge_easy_wins_repository.dart';
import 'package:brick_clean/features/easy_wins/data/photo_manager_reader.dart';
import 'package:brick_clean/features/easy_wins/domain/easy_wins_repository.dart';
import 'package:brick_clean/features/easy_wins/domain/identical_scanner.dart';
import 'package:brick_clean/features/easy_wins/domain/media_reader.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'easy_wins_providers.g.dart';

@Riverpod(keepAlive: true)
EasyWinsRepository easyWinsRepository(Ref ref) =>
    BridgeEasyWinsRepository(() => ref.read(cleanEngineProvider.future));

@Riverpod(keepAlive: true)
MediaReader mediaReader(Ref ref) => const PhotoManagerReader();

@Riverpod(keepAlive: true)
IdenticalScanner identicalScanner(Ref ref) => IdenticalScanner(
  ref.watch(easyWinsRepositoryProvider),
  ref.watch(mediaReaderProvider),
);
