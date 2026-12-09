import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/insights/domain/insights.dart';
import 'package:brick_clean/features/insights/domain/insights_failure.dart';
import 'package:brick_clean/features/insights/domain/insights_repository.dart';
import 'package:brick_clean/src/rust/api/engine.dart' as rust;
import 'package:brick_clean/src/rust/api/review.dart' as rust;

class BridgeInsightsRepository implements InsightsRepository {
  const new(this._engine);

  final Future<rust.CleanEngine> Function() _engine;

  @override
  InsightsResult<ReviewStats> stats(DateTime now) => _guard(() async {
    final stats = await (await _engine()).readStats(
      nowMs: now.millisecondsSinceEpoch,
      offsetMinutes: now.timeZoneOffset.inMinutes,
    );
    return ReviewStats(
      reviewed: stats.reviewed,
      kept: stats.kept,
      skipped: stats.skipped,
      removed: stats.removed,
      freedBytes: stats.freedBytes,
      convertedBytes: stats.convertedBytes,
      removedUnknownSize: stats.removedUnknownSize,
      currentStreak: stats.currentStreak,
      longestStreak: stats.longestStreak,
      sessions: stats.sessions.map(_session).toList(growable: false),
    );
  });

  @override
  InsightsResult<WidgetFigures> widgetFigures(DateTime now) => _guard(() async {
    final snapshot = await (await _engine()).widgetSnapshot(
      nowMs: now.millisecondsSinceEpoch,
      offsetMinutes: now.timeZoneOffset.inMinutes,
    );
    return WidgetFigures(
      year: snapshot.year,
      month: snapshot.month,
      left: snapshot.left,
      reviewed: snapshot.reviewed,
      currentStreak: snapshot.currentStreak,
    );
  });

  @override
  InsightsResult<ExportFile> export(DateTime now) => _guard(() async {
    final export = await (await _engine()).exportData(
      nowMs: now.millisecondsSinceEpoch,
      offsetMinutes: now.timeZoneOffset.inMinutes,
    );
    return ExportFile(json: export.json, byteSize: export.byteSize.toInt());
  });

  static SessionFigures _session(rust.CleanSessionStats stats) =>
      SessionFigures(
        sessionId: stats.sessionId,
        open: stats.open,
        reviewed: stats.reviewed,
        kept: stats.kept,
        skipped: stats.skipped,
        removed: stats.removed,
        freedBytes: stats.freedBytes,
        convertedBytes: stats.convertedBytes,
        removedUnknownSize: stats.removedUnknownSize,
      );

  Future<Result<T, InsightsFailure>> _guard<T>(
    Future<T> Function() call,
  ) async {
    try {
      return Ok(await call());
    } on rust.CleanFailure catch (failure) {
      return Err(switch (failure.code) {
        'storage.wrong_key' || 'storage.invalid_key' => const InsightsLocked(),
        'storage.database_newer' => const InsightsNewerData(),
        'clean.export.not_writable' => const ExportNotWritable(),
        final code => InsightsUnexpected(code),
      });
    }
  }
}
