import 'package:brick_clean/features/easy_wins/data/memory_easy_wins_repository.dart';
import 'package:brick_clean/features/easy_wins/domain/scan.dart';
import 'package:brick_clean/features/easy_wins/presentation/easy_wins_screen.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_clean/l10n/app_localizations_en.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/easy_wins_fixtures.dart';

final _l10n = AppLocalizationsEn();

Future<void> _pump(
  WidgetTester tester,
  MemoryEasyWinsRepository repository,
) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: easyWinsOverrides(repository: repository),
      child: MaterialApp(
        theme: BrickTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const EasyWinsScreen(),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _scrollTo(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(
    finder,
    200,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('the best-shot label sits only on the suggested keeper', (
    tester,
  ) async {
    final series = duplicateGroup('s1', [1, 3, 5]);
    final repository = MemoryEasyWinsRepository(
      scanned: true,
      lists: {
        SuggestionKind.lookAlike: [
          series.copyWith(bestShot: series.members.first.item.assetId),
        ],
      },
    );
    await _pump(tester, repository);
    final label = find.text(_l10n.bestShotLabel);
    await _scrollTo(tester, label);
    expect(label, findsOneWidget);
    expect(find.text(_l10n.lookAlikeGroupTitle(3)), findsOneWidget);
    final row = find.ancestor(of: label, matching: find.byType(BrickListItem));
    expect(
      find.descendant(of: row, matching: find.text(_l10n.identicalKeep)),
      findsOneWidget,
    );
  });

  testWidgets('scanning one list asks only for that kind', (tester) async {
    final repository = MemoryEasyWinsRepository();
    await _pump(tester, repository);
    final scan = find.text(_l10n.screenLookAlikeScan);
    await _scrollTo(tester, scan);
    await tester.tap(scan);
    await tester.pumpAndSettle();
    expect(repository.scans, [
      {SuggestionKind.screenLookAlike},
    ]);
    expect(find.text(_l10n.screenLookAlikeScan), findsNothing);
    expect(find.text(_l10n.lookAlikeScan), findsOneWidget);
  });

  testWidgets('scanned soft shots offer their review queue', (tester) async {
    await _pump(tester, MemoryEasyWinsRepository(scanned: true));
    final open = find.text(_l10n.softShotsOpen);
    await _scrollTo(tester, open);
    expect(open, findsOneWidget);
  });

  testWidgets('a group of look-alikes renders at text scale 2, right to left', (
    tester,
  ) async {
    final series = duplicateGroup('s1', [1, 3]);
    await tester.pumpWidget(
      ProviderScope(
        overrides: easyWinsOverrides(
          repository: MemoryEasyWinsRepository(
            scanned: true,
            lists: {
              SuggestionKind.lookAlike: [
                series.copyWith(bestShot: series.members.first.item.assetId),
              ],
            },
          ),
        ),
        child: MaterialApp(
          theme: BrickTheme.dark(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(2)),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: child!,
            ),
          ),
          home: const EasyWinsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await _scrollTo(tester, find.text(_l10n.bestShotLabel));
    expect(tester.takeException(), isNull);
  });
}
