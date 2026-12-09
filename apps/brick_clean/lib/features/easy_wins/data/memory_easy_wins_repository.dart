import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/easy_wins/domain/duplicate_group.dart';
import 'package:brick_clean/features/easy_wins/domain/easy_wins_failure.dart';
import 'package:brick_clean/features/easy_wins/domain/easy_wins_repository.dart';
import 'package:brick_clean/features/easy_wins/domain/scan.dart';

class MemoryEasyWinsRepository implements EasyWinsRepository {
  new({
    List<ScanWork> work = const [],
    List<DuplicateGroup> groups = const [],
    this.scanned = false,
  }) : _work = [...work],
       _groups = [...groups];

  final List<ScanWork> _work;
  final List<DuplicateGroup> _groups;
  final Map<String, Set<String>> resolved = {};
  final List<(String, ScanInput)> submitted = [];
  final Set<String> _done = {};
  final Set<String> _issued = {};
  bool scanned;
  int notScanned = 0;
  EasyWinsFailure? failure;
  String? _running;
  bool cancelled = false;
  int _scans = 0;

  @override
  EasyWinsResult<({String scanId, ScanProgress progress})> startScan() async {
    final failure = this.failure;
    if (failure != null) return Err(failure);
    if (_running != null) return const Err(ScanAlreadyRunning());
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
      scanned = true;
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
      UnreadableInput() || ChangedInput() => true,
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
  EasyWinsResult<DuplicateList> identicalGroups() async {
    final failure = this.failure;
    if (failure != null) return Err(failure);
    if (!scanned) return const Err(ScanNotRun());
    return Ok(DuplicateList(groups: [..._groups], notScanned: notScanned));
  }

  @override
  EasyWinsResult<GroupResolution> resolve(
    String groupId,
    Set<String> keep,
  ) async {
    final index = _groups.indexWhere((g) => g.groupId == groupId);
    if (index < 0) return const Err(GroupGone());
    if (keep.isEmpty) return const Err(GroupNeedsKeeper());
    final group = _groups.removeAt(index);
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
    final before = _groups.length;
    _groups.removeWhere((g) => g.groupId == groupId);
    if (_groups.length == before) return const Err(GroupGone());
    return const Ok(null);
  }

  ScanProgress get _progress =>
      ScanProgress(finished: _done.length, total: _work.length);
}
