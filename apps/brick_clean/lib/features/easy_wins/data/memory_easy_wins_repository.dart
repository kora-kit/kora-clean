import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/easy_wins/domain/duplicate_group.dart';
import 'package:brick_clean/features/easy_wins/domain/easy_wins_failure.dart';
import 'package:brick_clean/features/easy_wins/domain/easy_wins_repository.dart';
import 'package:brick_clean/features/easy_wins/domain/scan.dart';

class MemoryEasyWinsRepository implements EasyWinsRepository {
  new({
    List<ScanWork> work = const [],
    List<DuplicateGroup> groups = const [],
    Map<SuggestionKind, List<DuplicateGroup>> lists = const {},
    bool scanned = false,
  }) : _work = [...work],
       _lists = {
         SuggestionKind.identical: [...groups],
         for (final entry in lists.entries) entry.key: [...entry.value],
       },
       scannedKinds = scanned ? {...SuggestionKind.values} : {};

  final List<ScanWork> _work;
  final Map<SuggestionKind, List<DuplicateGroup>> _lists;
  final Set<SuggestionKind> scannedKinds;
  Set<SuggestionKind> _scanning = const {};
  final List<Set<SuggestionKind>> scans = [];
  final Map<String, Set<String>> resolved = {};
  final List<(String, ScanInput)> submitted = [];
  final Set<String> _done = {};
  final Set<String> _issued = {};
  int notScanned = 0;
  EasyWinsFailure? failure;
  String? _running;
  bool cancelled = false;
  int _scans = 0;

  @override
  EasyWinsResult<({String scanId, ScanProgress progress})> startScan(
    Set<SuggestionKind> kinds,
  ) async {
    final failure = this.failure;
    if (failure != null) return Err(failure);
    if (_running != null) return const Err(ScanAlreadyRunning());
    _scanning = kinds;
    scans.add(kinds);
    final scanId = 'scan-${_scans++}';
    _running = scanId;
    cancelled = false;
    _issued.clear();
    return Ok((scanId: scanId, progress: _progress));
  }

  @override
  EasyWinsResult<ScanBatch> next(String scanId, int limit) async {
    if (_running != scanId) return const Err(ScanCancelled());
    final open = _work.where(
      (w) => !_done.contains(w.assetId) && !_issued.contains(w.assetId),
    );
    final batch = open.take(limit).toList(growable: false);
    _issued.addAll(batch.map((w) => w.assetId));
    final finished = _done.length == _work.length;
    if (finished) {
      _running = null;
      scannedKinds.addAll(_scanning);
    }
    return Ok(ScanBatch(work: batch, finished: finished, progress: _progress));
  }

  @override
  EasyWinsResult<ScanProgress> submit(
    String scanId,
    String assetId,
    ScanInput input,
  ) async {
    if (_running != scanId) return const Err(ScanCancelled());
    submitted.add((assetId, input));
    final complete = switch (input) {
      ChunkInput(:final chunk) || CompareInput(:final chunk) => chunk.last,
      PreviewInput() || UnreadableInput() || ChangedInput() => true,
    };
    if (complete) {
      _done.add(assetId);
      _issued.remove(assetId);
    }
    return Ok(_progress);
  }

  @override
  EasyWinsResult<ScanProgress> cancel(String scanId) async {
    if (_running == scanId) {
      _running = null;
      cancelled = true;
    }
    return Ok(_progress);
  }

  @override
  EasyWinsResult<DuplicateList> groups(SuggestionKind kind) async {
    final failure = this.failure;
    if (failure != null) return Err(failure);
    if (!scannedKinds.contains(kind)) return const Err(ScanNotRun());
    return Ok(
      DuplicateList(groups: [...?_lists[kind]], notScanned: notScanned),
    );
  }

  @override
  EasyWinsResult<GroupResolution> resolve(
    String groupId,
    Set<String> keep,
  ) async {
    final list = _listOf(groupId);
    if (list == null) return const Err(GroupGone());
    if (keep.isEmpty) return const Err(GroupNeedsKeeper());
    final group = list.firstWhere((g) => g.groupId == groupId);
    list.remove(group);
    resolved[groupId] = keep;
    return Ok(
      GroupResolution(
        sessionId: 'identical-session',
        kept: keep.length,
        removed: group.members.length - keep.length,
      ),
    );
  }

  @override
  EasyWinsResult<void> dismiss(String groupId) async {
    final list = _listOf(groupId);
    if (list == null) return const Err(GroupGone());
    list.removeWhere((g) => g.groupId == groupId);
    return const Ok(null);
  }

  List<DuplicateGroup>? _listOf(String groupId) {
    for (final list in _lists.values) {
      if (list.any((g) => g.groupId == groupId)) return list;
    }
    return null;
  }

  ScanProgress get _progress =>
      ScanProgress(finished: _done.length, total: _work.length);
}
