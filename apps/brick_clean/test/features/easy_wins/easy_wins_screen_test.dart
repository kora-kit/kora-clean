import 'package:brick_clean/features/easy_wins/data/memory_easy_wins_repository.dart';
import 'package:brick_clean/features/easy_wins/data/memory_media_reader.dart';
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
  WidgetTester tester, {
  MemoryEasyWinsRepository? repository,
  MemoryMediaReader? reader,
  LifetimeUnlockStore? store,
  bool dark = false,
  TextDirection direction = TextDirection.ltr,
  double textScale = 1,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: easyWinsOverrides(
        repository: repository,
        reader: reader,
        store: store,
      ),
      child: MaterialApp(
        theme: dark ? BrickTheme.dark() : BrickTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: Directionality(textDirection: direction, child: child!),
        ),
        home: const EasyWinsScreen(),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

MemoryEasyWinsRepository _scanned() => MemoryEasyWinsRepository(
  scanned: true,
  groups: [
    duplicateGroup('g1', [1, 3, 5]),
    duplicateGroup('g2', [2, 4]),
  ],
);

Future<void> _scrollTo(WidgetTester tester, Finder finder) => tester
    .scrollUntilVisible(finder, 200, scrollable: find.byType(Scrollable).first);

void main() {
  testWidgets('without the unlock the lists stay closed and offer the unlock', (
    tester,
  ) async {
    await _pump(tester, store: MemoryLifetimeUnlockStore(catalog: null));
    expect(find.text(_l10n.unlockHeadline), findsOneWidget);
    expect(find.text(_l10n.queueScreenCaptures), findsNothing);
    await tester.tap(find.text(_l10n.unlockBuy));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.unlockFailedNotFound), findsOneWidget);
    expect(find.text(_l10n.queueScreenCaptures), findsNothing);
  });

  testWidgets('a completed purchase opens the lists', (tester) async {
    await _pump(tester, store: MemoryLifetimeUnlockStore());
    await tester.tap(find.text(_l10n.unlockBuy));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.queueScreenCaptures), findsOneWidget);
    expect(find.text(_l10n.queueLargeVideos), findsOneWidget);
  });

  testWidgets('before any scan only the scan button is offered', (
    tester,
  ) async {
    await _pump(tester);
    expect(find.text(_l10n.identicalScan), findsOneWidget);
    expect(find.text(_l10n.identicalNone), findsNothing);
  });

  testWidgets('scanning streams the items and then shows the result', (
    tester,
  ) async {
    final repository = MemoryEasyWinsRepository(
      work: [const HashWork(assetId: 'a', platformId: 'pa', partCount: 1)],
    );
    final reader = MemoryMediaReader(
      files: {
        'pa': [
          [1, 2, 3],
        ],
      },
    );
    await _pump(tester, repository: repository, reader: reader);
    await tester.tap(find.text(_l10n.identicalScan));
    await tester.pumpAndSettle();
    expect(reader.reads, ['pa']);
    expect(find.text(_l10n.identicalNone), findsOneWidget);
    expect(find.text(_l10n.identicalScanAgain), findsOneWidget);
  });

  testWidgets('each group starts with its suggested keeper', (tester) async {
    await _pump(tester, repository: _scanned());
    await _scrollTo(tester, find.text(_l10n.identicalGroupTitle(3)));
    expect(find.text(_l10n.identicalGroupTitle(3)), findsOneWidget);
    expect(find.text(_l10n.identicalKeep), findsNWidgets(2));
  });

  testWidgets('applying a group sends the chosen keepers and offers the tray', (
    tester,
  ) async {
    final repository = _scanned();
    await _pump(tester, repository: repository);
    final second = find.textContaining('Nov 7');
    await _scrollTo(tester, second);
    await tester.tap(second);
    await tester.pumpAndSettle();
    final apply = find.text(_l10n.identicalApply).first;
    await _scrollTo(tester, apply);
    await tester.tap(apply);
    await tester.pumpAndSettle();
    expect(repository.resolved['g1'], {'asset-1', 'asset-5'});
    await _scrollTo(tester, find.text(_l10n.identicalOpenTray));
    expect(find.text(_l10n.identicalAdded), findsOneWidget);
  });

  testWidgets('a group cannot be applied once every copy is set to remove', (
    tester,
  ) async {
    final repository = MemoryEasyWinsRepository(
      scanned: true,
      groups: [
        duplicateGroup('g2', [2, 4]),
      ],
    );
    await _pump(tester, repository: repository);
    final keeper = find.textContaining('Nov 4');
    await _scrollTo(tester, keeper);
    await tester.tap(keeper);
    await tester.pumpAndSettle();
    final apply = find.widgetWithText(BrickButton, _l10n.identicalApply);
    await _scrollTo(tester, apply);
    expect(tester.widget<BrickButton>(apply).onPressed, isNull);
    expect(repository.resolved, isEmpty);
  });

  testWidgets('a hidden group leaves the list', (tester) async {
    final repository = _scanned();
    await _pump(tester, repository: repository);
    final hide = find.text(_l10n.identicalHide).first;
    await _scrollTo(tester, hide);
    await tester.tap(hide);
    await tester.pumpAndSettle();
    expect(find.text(_l10n.identicalGroupTitle(3)), findsNothing);
  });

  testWidgets('items not scanned yet are counted', (tester) async {
    final repository = _scanned()..notScanned = 4;
    await _pump(tester, repository: repository);
    await _scrollTo(tester, find.text(_l10n.identicalNotScanned(4)));
    expect(find.text(_l10n.identicalNotScanned(4)), findsOneWidget);
  });

  for (final dark in [false, true]) {
    testWidgets('groups render at text scale 2, right to left, dark $dark', (
      tester,
    ) async {
      await _pump(
        tester,
        repository: _scanned(),
        dark: dark,
        direction: TextDirection.rtl,
        textScale: 2,
      );
      await _scrollTo(tester, find.text(_l10n.identicalApply).last);
      expect(tester.takeException(), isNull);
    });
  }
}
