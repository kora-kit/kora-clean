import 'package:brick_clean/app/engine_providers.dart';
import 'package:brick_clean/features/library_access/data/bridge_library_repository.dart';
import 'package:brick_clean/features/library_access/data/photo_manager_gateway.dart';
import 'package:brick_clean/features/library_access/domain/library_repository.dart';
import 'package:brick_clean/features/library_access/domain/library_syncer.dart';
import 'package:brick_clean/features/library_access/domain/photo_library_gateway.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'library_providers.g.dart';

@Riverpod(keepAlive: true)
LibraryRepository libraryRepository(Ref ref) =>
    BridgeLibraryRepository(() => ref.read(cleanEngineProvider.future));

@Riverpod(keepAlive: true)
PhotoLibraryGateway photoLibraryGateway(Ref ref) => PhotoManagerGateway();

@Riverpod(keepAlive: true)
LibrarySyncer librarySyncer(Ref ref) => LibrarySyncer(
  ref.watch(photoLibraryGatewayProvider),
  ref.watch(libraryRepositoryProvider),
);
