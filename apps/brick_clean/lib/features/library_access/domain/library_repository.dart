import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/library_access/domain/library_access.dart';
import 'package:brick_clean/features/library_access/domain/library_failure.dart';
import 'package:brick_clean/features/library_access/domain/library_item.dart';
import 'package:brick_clean/features/library_access/domain/library_status.dart';

abstract interface class LibraryRepository {
  Future<Result<LibraryStatus, LibraryFailure>> status();

  Future<Result<SyncCounts, LibraryFailure>> syncPage({
    required int generation,
    required LibraryAccess access,
    required List<LibraryItem> items,
    required bool last,
  });
}
