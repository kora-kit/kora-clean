import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/easy_wins/domain/duplicate_group.dart';
import 'package:brick_clean/features/easy_wins/domain/easy_wins_failure.dart';
import 'package:brick_clean/features/easy_wins/domain/easy_wins_repository.dart';
import 'package:brick_clean/features/easy_wins/domain/scan.dart';
import 'package:brick_clean/features/review/data/bridge_review_repository.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/src/rust/api/easy_wins.dart' as rust;
import 'package:brick_clean/src/rust/api/engine.dart' as rust;
import 'package:brick_clean/src/rust/api/review.dart' as rust;

class BridgeEasyWinsRepository implements EasyWinsRepository {
  const new(this._engine);

  final Future<rust.CleanEngine> Function() _engine;

  @override
  EasyWinsResult<({String scanId, ScanProgress progress})> startScan() =>
      _guard(() async {
        final started = await (await _engine()).startScan(
          kinds: [rust.CleanScanKind.identical],
        );
        return (scanId: started.scanId, progress: _progress(started.progress));
      });

  @override
  EasyWinsResult<ScanBatch> next(String scanId, int limit) => _guard(() async {
    final batch = await (await _engine()).nextScanWork(
      scanId: scanId,
      limit: limit,
    );
    return ScanBatch(
      work: batch.work.map(_work).toList(growable: false),
      finished: batch.finished,
      progress: _progress(batch.progress),
    );
  });

  @override
  EasyWinsResult<ScanProgress> submit(
    String scanId,
    String assetId,
    ScanInput input,
  ) => _guard(
    () async => _progress(
      await (await _engine()).submitScanInput(
        scanId: scanId,
        assetId: assetId,
        input: switch (input) {
          ChunkInput(:final chunk) => rust.CleanScanInput.chunk(
            at: _at(chunk),
            bytes: chunk.bytes,
          ),
          CompareInput(:final chunk, :final referenceBytes) =>
            rust.CleanScanInput.compareChunk(
              at: _at(chunk),
              bytes: chunk.bytes,
              referenceBytes: referenceBytes,
            ),
          UnreadableInput() => const rust.CleanScanInput.unreadable(),
          ChangedInput() => const rust.CleanScanInput.changed(),
        },
      ),
    ),
  );

  @override
  EasyWinsResult<ScanProgress> cancel(String scanId) => _guard(
    () async => _progress(await (await _engine()).cancelScan(scanId: scanId)),
  );

  @override
  EasyWinsResult<DuplicateList> identicalGroups() => _guard(() async {
    final list = await (await _engine()).listGroups(
      kind: rust.CleanGroupListKind.identical,
    );
    return DuplicateList(
      groups: list.groups.map(_group).toList(growable: false),
      notScanned: list.notScanned,
    );
  });

  @override
  EasyWinsResult<GroupResolution> resolve(String groupId, Set<String> keep) =>
      _guard(() async {
        final resolution = await (await _engine()).resolveGroup(
          groupId: groupId,
          keep: keep.toList(growable: false),
        );
        return GroupResolution(
          sessionId: resolution.sessionId,
          kept: resolution.kept,
          removed: resolution.removed,
        );
      });

  @override
  EasyWinsResult<void> dismiss(String groupId) => _guard(() async {
    await (await _engine()).dismissGroup(groupId: groupId);
  });

  Future<Result<T, EasyWinsFailure>> _guard<T>(
    Future<T> Function() call,
  ) async {
    try {
      return Ok(await call());
    } on rust.CleanFailure catch (failure) {
      return Err(_toFailure(failure.code));
    }
  }

  static rust.CleanPartChunk _at(MediaChunk chunk) => rust.CleanPartChunk(
    part_: chunk.part,
    offset: BigInt.from(chunk.offset),
    partSize: BigInt.from(chunk.partSize),
    last: chunk.last,
  );

  static ScanProgress _progress(rust.CleanScanProgress progress) =>
      ScanProgress(finished: progress.finished, total: progress.total);

  static ScanWork _work(rust.CleanScanWork work) => switch (work) {
    rust.CleanScanWork_Hash(
      :final assetId,
      :final platformId,
      :final partCount,
    ) =>
      HashWork(assetId: assetId, platformId: platformId, partCount: partCount),
    rust.CleanScanWork_Compare(
      :final assetId,
      :final platformId,
      :final referenceId,
      :final referencePlatformId,
      :final partCount,
    ) =>
      CompareWork(
        assetId: assetId,
        platformId: platformId,
        referenceId: referenceId,
        referencePlatformId: referencePlatformId,
        partCount: partCount,
      ),
  };

  static Decision _decision(rust.CleanDecision decision) => switch (decision) {
    rust.CleanDecision.keep => Decision.keep,
    rust.CleanDecision.remove => Decision.remove,
    rust.CleanDecision.skip => Decision.skip,
    rust.CleanDecision.undecided => Decision.undecided,
  };

  static DuplicateGroup _group(rust.CleanGroup group) => DuplicateGroup(
    groupId: group.groupId,
    members: [
      for (final member in group.members)
        GroupMember(
          item: BridgeReviewRepository.itemOf(member.item),
          suggested: _decision(member.suggested),
          current: member.current == null ? null : _decision(member.current!),
        ),
    ],
    reclaimableBytes: group.reclaimableBytes,
  );

  static EasyWinsFailure _toFailure(String code) => switch (code) {
    'storage.wrong_key' || 'storage.invalid_key' => const EasyWinsLocked(),
    'storage.database_newer' => const EasyWinsNewerData(),
    'clean.group.scan_not_run' => const ScanNotRun(),
    'clean.scan.already_running' => const ScanAlreadyRunning(),
    'command.cancelled' => const ScanCancelled(),
    'clean.group.unknown' ||
    'clean.group.closed' ||
    'clean.group.not_a_member' => const GroupGone(),
    'clean.group.no_keeper' => const GroupNeedsKeeper(),
    'clean.decision.item_locked' => const GroupItemLocked(),
    _ => EasyWinsUnexpected(code),
  };
}
