import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'duplicate_group.freezed.dart';

@freezed
abstract class GroupMember with _$GroupMember {
  const factory({
    required ReviewItem item,
    required Decision suggested,
    Decision? current,
  }) = _GroupMember;
}

@freezed
abstract class DuplicateGroup with _$DuplicateGroup {
  const factory({
    required String groupId,
    required List<GroupMember> members,
    required int reclaimableBytes,
    String? bestShot,
  }) = _DuplicateGroup;
}

@freezed
abstract class DuplicateList with _$DuplicateList {
  const factory({
    required List<DuplicateGroup> groups,
    required int notScanned,
  }) = _DuplicateList;
}

@freezed
abstract class GroupResolution with _$GroupResolution {
  const factory({
    required String sessionId,
    required int kept,
    required int removed,
  }) = _GroupResolution;
}
