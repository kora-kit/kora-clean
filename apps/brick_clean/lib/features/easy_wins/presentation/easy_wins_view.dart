import 'package:brick_clean/features/easy_wins/domain/duplicate_group.dart';
import 'package:brick_clean/features/easy_wins/domain/easy_wins_failure.dart';
import 'package:brick_clean/features/easy_wins/domain/scan.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'easy_wins_view.freezed.dart';

@freezed
abstract class EasyWinsView with _$EasyWinsView {
  const factory({
    @Default({}) Map<SuggestionKind, DuplicateList> lists,
    SuggestionKind? scanning,
    @Default(false) bool busy,
    ScanProgress? progress,
    EasyWinsFailure? notice,
    SuggestionKind? noticeKind,
    String? traySessionId,
    SuggestionKind? trayKind,
    @Default({}) Map<String, Set<String>> choices,
  }) = _EasyWinsView;
}

extension EasyWinsChoice on EasyWinsView {
  Set<String> keepersOf(DuplicateGroup group) =>
      choices[group.groupId] ??
      {
        for (final member in group.members)
          if (member.suggested == Decision.keep) member.item.assetId,
      };

  bool get idle => !busy && scanning == null;
}
