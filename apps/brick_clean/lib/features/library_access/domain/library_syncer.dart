import 'dart:async';

import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/library_access/domain/library_access.dart';
import 'package:brick_clean/features/library_access/domain/library_failure.dart';
import 'package:brick_clean/features/library_access/domain/library_item.dart';
import 'package:brick_clean/features/library_access/domain/library_repository.dart';
import 'package:brick_clean/features/library_access/domain/library_status.dart';
import 'package:brick_clean/features/library_access/domain/photo_library_gateway.dart';

class LibrarySyncer {
  new(this._gateway, this._repository, {this.pageSize = 500});

  final PhotoLibraryGateway _gateway;
  final LibraryRepository _repository;
  final int pageSize;
  Future<void> _tail = Future.value();

  Future<Result<LibraryStatus, LibraryFailure>> sync(LibraryAccess access) {
    final done = Completer<Result<LibraryStatus, LibraryFailure>>();
    _tail = _tail.then((_) async => done.complete(await _run(access)));
    return done.future;
  }

  Future<Result<LibraryStatus, LibraryFailure>> _run(
    LibraryAccess access,
  ) async {
    final before = await _repository.status();
    if (access == LibraryAccess.notAsked) return before;
    final LibraryStatus current;
    switch (before) {
      case Err(:final failure):
        return Err(failure);
      case Ok(:final value):
        current = value;
    }
    final generation = current.generation + 1;
    for (var index = 0; ; index++) {
      final page = access.seesLibrary
          ? await _gateway.readPage(index: index, size: pageSize)
          : (items: const <LibraryItem>[], last: true);
      final applied = await _repository.syncPage(
        generation: generation,
        access: access,
        items: page.items,
        last: page.last,
      );
      if (applied case Err(:final failure)) return Err(failure);
      if (page.last) return await _repository.status();
    }
  }
}
