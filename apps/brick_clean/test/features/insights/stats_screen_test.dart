import 'package:brick_clean/app/clock.dart';
import 'package:brick_clean/features/insights/data/memory_export_saver.dart';
import 'package:brick_clean/features/insights/data/memory_insights_repository.dart';
import 'package:brick_clean/features/insights/domain/export_saver.dart';
import 'package:brick_clean/features/insights/domain/insights.dart';
import 'package:brick_clean/features/insights/domain/insights_failure.dart';
import 'package:brick_clean/features/insights/presentation/stats_screen.dart';
import 'package:brick_clean/features/review/presentation/review_text.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_clean/l10n/app_localizations_en.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/insights_fixtures.dart';

final _l10n = AppLocalizationsEn();

const _stats = ReviewStats(
  reviewed: 12,
  kept: 7,
  skipped: 2,
  removed: 3,
  freedBytes: 3000000,
  removedUnknownSize: 1,
  currentStreak: 4,
  longestStreak: 9,
  sessions: [
    SessionFigures(
      sessionId: 's1',
      open: false,
      reviewed: 8,
      kept: 5,
      skipped: 1,
      removed: 2,
      freedBytes: 2000000,
      removedUnknownSize: 0,
    ),
    SessionFigures(
      sessionId: 's2',
      open: true,
      reviewed: 4,
      kept: 2,
      skipped: 1,
      removed: 1,
      freedBytes: 1000000,
      removedUnknownSize: 1,
    ),
  ],
);

Future<void> _pump(
  WidgetTester tester, {
  MemoryInsightsRepository? repository,
  MemoryExportSaver? saver,
  bool dark = false,
  TextDirection direction = TextDirection.ltr,
  double textScale = 1,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      key: UniqueKey(),
      overrides: [
        clockProvider.overrideWithValue(() => DateTime(2026, 12, 9)),
        ...insightsOverrides(
          repository:
              repository ?? MemoryInsightsRepository(reviewStats: _stats),
          saver: saver,
        ),
      ],
      child: MaterialApp(
        theme: dark ? BrickTheme.dark() : BrickTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: Directionality(textDirection: direction, child: child!),
        ),
        home: const StatsScreen(),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _export(WidgetTester tester) async {
  final button = find.text(_l10n.exportAction);
  await tester.scrollUntilVisible(
    button,
    200,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.ensureVisible(button);
  await tester.pumpAndSettle();
  await tester.tap(button);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('figures show streaks, space sent to the trash and sessions', (
    tester,
  ) async {
    await _pump(tester);
    expect(find.text(_l10n.statsCurrentStreak(4)), findsOneWidget);
    expect(find.text(_l10n.statsLongestStreak(9)), findsOneWidget);
    expect(find.text(_l10n.statsFreed(_l10n.bytes(3000000))), findsOneWidget);
    expect(find.text(_l10n.statsFreedDetail), findsOneWidget);
    expect(find.text(_l10n.statsUnknownSize(1)), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text(_l10n.statsSession(2)),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text(_l10n.statsSession(1)), findsOneWidget);
  });

  testWidgets('space returned by conversions has its own line and joins the '
      'total, and no line appears without conversions', (tester) async {
    await _pump(tester);
    expect(find.text(_l10n.statsConverted(_l10n.bytes(0))), findsNothing);
    await _pump(
      tester,
      repository: MemoryInsightsRepository(
        reviewStats: _stats.copyWith(convertedBytes: 2000000),
      ),
    );
    expect(
      find.text(_l10n.statsConverted(_l10n.bytes(2000000))),
      findsOneWidget,
    );
    expect(find.text(_l10n.statsTotal(_l10n.bytes(5000000))), findsOneWidget);
  });

  testWidgets('with nothing reviewed the export is still offered', (
    tester,
  ) async {
    await _pump(tester, repository: MemoryInsightsRepository());
    expect(find.text(_l10n.statsEmptyTitle), findsOneWidget);
    expect(find.text(_l10n.exportAction), findsOneWidget);
  });

  testWidgets('a failure to read is shown with a retry', (tester) async {
    await _pump(
      tester,
      repository: MemoryInsightsRepository()..failure = const InsightsLocked(),
    );
    expect(find.text(_l10n.reviewFailureLocked), findsOneWidget);
    expect(find.text(_l10n.reviewRetry), findsOneWidget);
  });

  testWidgets('an export is saved under a dated name and confirmed', (
    tester,
  ) async {
    final saver = MemoryExportSaver();
    await _pump(
      tester,
      repository: MemoryInsightsRepository(
        reviewStats: _stats,
        exportJson: '{"format":"x"}',
      ),
      saver: saver,
    );
    await _export(tester);
    expect(saver.saved.keys, ['brick-clean-export-2026-12-09.json']);
    expect(String.fromCharCodes(saver.saved.values.single), '{"format":"x"}');
    expect(find.text(_l10n.exportSaved), findsOneWidget);
  });

  testWidgets('a cancelled save says nothing was saved', (tester) async {
    final saver = MemoryExportSaver(outcome: SaveOutcome.cancelled);
    await _pump(tester, saver: saver);
    await _export(tester);
    expect(saver.saved, isEmpty);
    expect(find.text(_l10n.exportCancelled), findsOneWidget);
  });

  for (final dark in [false, true]) {
    testWidgets('figures render at text scale 2, right to left, dark $dark', (
      tester,
    ) async {
      await _pump(
        tester,
        dark: dark,
        direction: TextDirection.rtl,
        textScale: 2,
      );
      await tester.scrollUntilVisible(
        find.text(_l10n.exportAction),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(tester.takeException(), isNull);
    });
  }
}
