import 'dart:async';

import 'package:brick_clean/features/library_access/domain/library_access.dart';
import 'package:brick_clean/features/library_access/domain/library_item.dart';
import 'package:brick_clean/features/library_access/domain/photo_library_gateway.dart';

class MemoryPhotoLibraryGateway implements PhotoLibraryGateway {
  new({
    this.access = LibraryAccess.notAsked,
    this.grantOnRequest = LibraryAccess.full,
    List<LibraryItem> items = const [],
  }) : items = [...items];

  LibraryAccess access;
  LibraryAccess grantOnRequest;
  List<LibraryItem> items;
  int requests = 0;
  int selectionChanges = 0;
  int settingsOpened = 0;
  final _changes = StreamController<void>.broadcast();

  void notifyChange() => _changes.add(null);

  @override
  Future<LibraryAccess> currentAccess() async => access;

  @override
  Future<LibraryAccess> requestAccess() async {
    requests++;
    return access = grantOnRequest;
  }

  @override
  Future<void> changeSelection() async => selectionChanges++;

  @override
  Future<void> openSettings() async => settingsOpened++;

  @override
  Future<LibraryPage> readPage({required int index, required int size}) async {
    if (!access.seesLibrary) return (items: const <LibraryItem>[], last: true);
    final start = index * size;
    if (start >= items.length) {
      return (items: const <LibraryItem>[], last: true);
    }
    final end = start + size >= items.length ? items.length : start + size;
    return (items: items.sublist(start, end), last: end == items.length);
  }

  @override
  Stream<void> get changes => _changes.stream;
}
