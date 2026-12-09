import 'package:brick_clean/app/unlock_providers.dart';
import 'package:brick_clean/features/easy_wins/data/easy_wins_providers.dart';
import 'package:brick_clean/features/easy_wins/data/memory_easy_wins_repository.dart';
import 'package:brick_clean/features/easy_wins/data/memory_media_reader.dart';
import 'package:brick_clean/features/easy_wins/domain/duplicate_group.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/misc.dart';

import 'review_fixtures.dart';

DuplicateGroup duplicateGroup(String id, List<int> members) => DuplicateGroup(
  groupId: id,
  members: [
    for (final (index, member) in members.indexed)
      GroupMember(
        item: reviewItem(member),
        suggested: index == 0 ? Decision.keep : Decision.remove,
      ),
  ],
  reclaimableBytes: (members.length - 1) * 1000000,
);

List<Override> easyWinsOverrides({
  MemoryEasyWinsRepository? repository,
  MemoryMediaReader? reader,
  LifetimeUnlockStore? store,
}) => [
  ...reviewOverrides(),
  easyWinsRepositoryProvider.overrideWithValue(
    repository ?? MemoryEasyWinsRepository(),
  ),
  mediaReaderProvider.overrideWithValue(reader ?? MemoryMediaReader()),
  unlockStoreProvider.overrideWithValue(
    store ?? MemoryLifetimeUnlockStore(unlocked: true),
  ),
];
