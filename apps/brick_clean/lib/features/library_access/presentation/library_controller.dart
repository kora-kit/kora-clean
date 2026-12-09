import 'dart:async';

import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/library_access/data/library_providers.dart';
import 'package:brick_clean/features/library_access/domain/library_access.dart';
import 'package:brick_clean/features/library_access/domain/library_failure.dart';
import 'package:brick_clean/features/library_access/domain/library_status.dart';
import 'package:brick_clean/features/library_access/domain/library_view.dart';
import 'package:brick_clean/features/review/data/review_providers.dart';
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
    final LibraryStatus status;
    switch (synced) {
      case Err(:final failure):
        return Err(failure);
      case Ok(:final value):
        status = value;
    }
    if (access == LibraryAccess.notAsked) {
      return Ok(LibraryView(access: access, status: status));
    }
    final recovered = await ref.read(trayCommitterProvider).recover(access);
    return switch (recovered) {
      Ok(:final value) => Ok(
        LibraryView(access: access, status: status, pendingCommits: value),
      ),
      Err() => const Err(LibraryUnexpected('clean.batch.recover')),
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
