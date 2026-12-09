import 'package:brick_clean/features/review/data/memory_media_remover.dart';
import 'package:brick_clean/features/review/data/memory_review_repository.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/presentation/tray_screen.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_clean/l10n/app_localizations_en.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/review_fixtures.dart';

final _l10n = AppLocalizationsEn();

Future<(MemoryReviewRepository, MemoryMediaRemover, String)> _tray(
  int removals,
) async {
  final items = reviewLibrary(4);
  final repository = MemoryReviewRepository(items: items);
  final remover = MemoryMediaRemover(
    library: items.map((item) => item.platformId),
  );
  final session = await startSession(
    repository,
    queue: const ReviewQueue.oldest(),
  );
  for (var i = 0; i < removals; i++) {
    await repository.record(session, 'asset-$i', Decision.remove);
  }
  return (repository, remover, session);
}

Future<void> _pump(
  WidgetTester tester,
  MemoryReviewRepository repository,
  MemoryMediaRemover remover,
  String session, {
  bool dark = false,
  TextDirection direction = TextDirection.ltr,
  double textScale = 1,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: reviewOverrides(repository: repository, remover: remover),
      child: MaterialApp(
        theme: dark ? BrickTheme.dark() : BrickTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: Directionality(textDirection: direction, child: child!),
        ),
        home: TrayScreen(sessionId: session),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Finder _button(String label) =>
    find.widgetWithText(BrickButton, label).hitTestable();

void main() {
  testWidgets('an empty tray shows its empty state and no commit button', (
    tester,
  ) async {
    final (repository, remover, session) = await _tray(0);
    await _pump(tester, repository, remover, session);
    expect(find.text(_l10n.trayEmptyTitle), findsOneWidget);
    expect(find.text(_l10n.trayCommit(0)), findsNothing);
  });

  testWidgets('an unknown session shows an error with a retry', (tester) async {
    await _pump(tester, MemoryReviewRepository(), MemoryMediaRemover(), 'x');
    expect(find.text(_l10n.reviewFailureSessionGone), findsOneWidget);
    expect(find.text(_l10n.reviewRetry), findsOneWidget);
  });

  testWidgets('keeping an item takes it out of the tray', (tester) async {
    final (repository, remover, session) = await _tray(2);
    await _pump(tester, repository, remover, session);
    expect(find.text(_l10n.trayCommit(2)), findsOneWidget);
    await tester.tap(_button(_l10n.trayKeep).first);
    await tester.pumpAndSettle();
    expect(find.text(_l10n.trayCommit(1)), findsOneWidget);
  });

  testWidgets('declining the app confirmation asks the system nothing', (
    tester,
  ) async {
    final (repository, remover, session) = await _tray(2);
    await _pump(tester, repository, remover, session);
    await tester.tap(_button(_l10n.trayCommit(2)));
    await tester.pumpAndSettle();
    await tester.tap(_button(_l10n.trayCancel));
    await tester.pumpAndSettle();
    expect(remover.requests, isEmpty);
    expect(find.text(_l10n.trayCommit(2)), findsOneWidget);
  });

  testWidgets('a confirmed commit shows what the system removed', (
    tester,
  ) async {
    final (repository, remover, session) = await _tray(3);
    await _pump(tester, repository, remover, session);
    await tester.tap(_button(_l10n.trayCommit(3)));
    await tester.pumpAndSettle();
    expect(find.textContaining(_l10n.trayConfirmRequests(1)), findsOneWidget);
    await tester.tap(_button(_l10n.trayConfirm));
    await tester.pumpAndSettle();
    expect(remover.requests, hasLength(1));
    expect(find.text(_l10n.resultAllTitle), findsOneWidget);
    expect(
      find.textContaining(
        _l10n.resultRemoved(3, _l10n.sizeAtLeast(_l10n.sizeMegabytes(2))),
      ),
      findsOneWidget,
    );
    await tester.tap(_button(_l10n.resultDone));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.trayEmptyTitle), findsOneWidget);
  });

  testWidgets('a dismissed system confirmation leaves the tray as it was', (
    tester,
  ) async {
    final (repository, remover, session) = await _tray(2);
    remover.accept = false;
    await _pump(tester, repository, remover, session);
    await tester.tap(_button(_l10n.trayCommit(2)));
    await tester.pumpAndSettle();
    await tester.tap(_button(_l10n.trayConfirm));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.resultCancelledTitle), findsOneWidget);
    await tester.tap(_button(_l10n.resultDone));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.trayCommit(2)), findsOneWidget);
  });

  for (final dark in [false, true]) {
    testWidgets('dark=$dark, text scale 2.0, right to left fits', (
      tester,
    ) async {
      final (repository, remover, session) = await _tray(3);
      await _pump(
        tester,
        repository,
        remover,
        session,
        dark: dark,
        direction: TextDirection.rtl,
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
      expect(find.text(_l10n.trayCommit(3)), findsOneWidget);
    });
  }
}
