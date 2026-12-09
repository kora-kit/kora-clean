import 'package:brick_clean/app/clock.dart';
import 'package:brick_clean/features/insights/data/insights_providers.dart';
import 'package:brick_clean/features/insights/data/memory_insights_repository.dart';
import 'package:brick_clean/features/insights/domain/insights.dart';
import 'package:brick_clean/features/library_access/presentation/home_hero.dart';
import 'package:brick_clean/features/review/presentation/review_text.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_clean/l10n/app_localizations_en.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

final _l10n = AppLocalizationsEn();

const _stats = ReviewStats(
  reviewed: 5,
  kept: 2,
  skipped: 1,
  removed: 2,
  freedBytes: 4000000,
  convertedBytes: 1000000,
  removedUnknownSize: 0,
  currentStreak: 3,
  longestStreak: 3,
  sessions: [],
);

Future<void> _pump(
  WidgetTester tester, {
  ReviewStats? stats,
  bool dark = false,
  double textScale = 1,
  TextDirection direction = TextDirection.ltr,
}) async {
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) =>
            BrickScaffold(body: ListView(children: const [HomeHero()])),
      ),
      GoRoute(
        path: '/review/:queue/:filter',
        builder: (_, state) => Text('review ${state.pathParameters['queue']}'),
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        clockProvider.overrideWithValue(() => DateTime.utc(2026, 12, 9)),
        insightsRepositoryProvider.overrideWithValue(
          stats == null
              ? MemoryInsightsRepository()
              : MemoryInsightsRepository(reviewStats: stats),
        ),
      ],
      child: MaterialApp.router(
        theme: dark ? BrickTheme.dark() : BrickTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: Directionality(textDirection: direction, child: child!),
        ),
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('the hero counts freed and converted space together', (
    tester,
  ) async {
    await _pump(tester, stats: _stats);
    expect(find.text(_l10n.bytes(5000000)), findsOneWidget);
    expect(find.text(_l10n.statsCurrentStreak(3)), findsOneWidget);
  });

  testWidgets('before any review the hero invites a first pass', (
    tester,
  ) async {
    await _pump(tester);
    expect(find.text(_l10n.homeHeroEmpty), findsOneWidget);
  });

  testWidgets('starting a review opens the newest queue', (tester) async {
    await _pump(tester, stats: _stats);
    await tester.tap(find.text(_l10n.homeHeroStart));
    await tester.pumpAndSettle();
    expect(find.textContaining('review '), findsOneWidget);
  });

  for (final dark in [false, true]) {
    testWidgets('the hero fits at text scale 2, right to left, dark $dark', (
      tester,
    ) async {
      await _pump(
        tester,
        stats: _stats,
        dark: dark,
        textScale: 2,
        direction: TextDirection.rtl,
      );
      expect(tester.takeException(), isNull);
    });
  }
}
