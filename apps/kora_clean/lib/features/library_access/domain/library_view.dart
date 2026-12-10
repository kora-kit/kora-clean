import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kora_clean/features/library_access/domain/library_access.dart';
import 'package:kora_clean/features/library_access/domain/library_status.dart';

part 'library_view.freezed.dart';

@freezed
abstract class LibraryView with _$LibraryView {
  const factory({
    required LibraryAccess access,
    required LibraryStatus status,
    @Default(0) int pendingCommits,
  }) = _LibraryView;
}
