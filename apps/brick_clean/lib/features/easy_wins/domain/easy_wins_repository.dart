import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/easy_wins/domain/duplicate_group.dart';
import 'package:brick_clean/features/easy_wins/domain/easy_wins_failure.dart';
import 'package:brick_clean/features/easy_wins/domain/scan.dart';

typedef EasyWinsResult<T> = Future<Result<T, EasyWinsFailure>>;

abstract interface class EasyWinsRepository {
  EasyWinsResult<({String scanId, ScanProgress progress})> startScan(
    Set<SuggestionKind> kinds,
  );

  EasyWinsResult<ScanBatch> next(String scanId, int limit);

  EasyWinsResult<ScanProgress> submit(
    String scanId,
    String assetId,
    ScanInput input,
  );

  EasyWinsResult<ScanProgress> cancel(String scanId);

  EasyWinsResult<DuplicateList> groups(SuggestionKind kind);

  EasyWinsResult<GroupResolution> resolve(String groupId, Set<String> keep);

  EasyWinsResult<void> dismiss(String groupId);
}
