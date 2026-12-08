import 'package:brick_clean/features/library_access/domain/library_access.dart';
import 'package:brick_clean/features/library_access/domain/library_item.dart';

typedef LibraryPage = ({List<LibraryItem> items, bool last});

abstract interface class PhotoLibraryGateway {
  Future<LibraryAccess> currentAccess();

  Future<LibraryAccess> requestAccess();

  Future<void> changeSelection();

  Future<void> openSettings();

  Future<LibraryPage> readPage({required int index, required int size});

  Stream<void> get changes;
}
