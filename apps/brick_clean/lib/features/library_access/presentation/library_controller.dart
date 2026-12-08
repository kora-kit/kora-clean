import 'dart:async';

import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/library_access/data/library_providers.dart';
import 'package:brick_clean/features/library_access/domain/library_failure.dart';
import 'package:brick_clean/features/library_access/domain/library_view.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'library_controller.g.dart';

@riverpod
class LibraryController extends _$LibraryController {
  @override
  Future<Result<LibraryView, LibraryFailure>> build() async {
    final gateway = ref.watch(photoLibraryGatewayProvider);
    final changes = gateway.changes.listen((_) => unawaited(reload()));
    ref.onDispose(changes.cancel);
    final access = await gateway.currentAccess();
    final synced = await ref.read(librarySyncerProvider).sync(access);
    return switch (synced) {
      Ok(:final value) => Ok(LibraryView(access: access, status: value)),
      Err(:final failure) => Err(failure),
    };
  }

  Future<void> requestAccess() async {
    await ref.read(photoLibraryGatewayProvider).requestAccess();
    await reload();
  }

  Future<void> changeSelection() async {
    await ref.read(photoLibraryGatewayProvider).changeSelection();
    await reload();
  }

  Future<void> openSettings() =>
      ref.read(photoLibraryGatewayProvider).openSettings();

  Future<void> reload() async {
    ref.invalidateSelf();
    await future;
  }
}
