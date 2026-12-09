import 'dart:async';

import 'package:brick_clean/features/review/data/memory_review_repository.dart';
import 'package:brick_clean/features/review/domain/review_failure.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/domain/review_repository.dart';
import 'package:brick_clean/features/review/domain/review_snapshot.dart';
import 'package:brick_clean/features/review/presentation/review_screen.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_clean/l10n/app_localizations_en.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/review_fixtures.dart';

final _l10n = AppLocalizationsEn();

const _target = ReviewTarget(
  queue: ReviewQueue.newest(),
  filter: MediaFilter.all,
);

class _NeverStarts extends MemoryReviewRepository {
  @override
  ReviewResult<ReviewSnapshot> start(
    ReviewTarget target, {
    List<String> albumMembers = const [],
  }) => Completer<Never>().future;
}

Future<void> _pump(
  WidgetTester tester,
  MemoryReviewRepository repository, {
  bool dark = false,
  TextDirection direction = TextDirection.ltr,
  double textScale = 1,
  bool settle = true,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: reviewOverrides(repository: repository),
      child: MaterialApp(
        theme: dark ? BrickTheme.dark() : BrickTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: Directionality(textDirection: direction, child: child!),
        ),
        home: const ReviewScreen(target: _target),
      ),
    ),
  );
  if (settle) await tester.pumpAndSettle();
}

Finder _button(String label) =>
    find.widgetWithText(BrickButton, label).hitTestable();

void main() {
  testWidgets('while the session starts a progress indicator is shown', (
    tester,
  ) async {
    await _pump(tester, _NeverStarts(), settle: false);
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('an empty queue shows an empty state, not an error', (
    tester,
  ) async {
    await _pump(tester, MemoryReviewRepository());
    expect(find.text(_l10n.reviewEmptyQueueTitle), findsOneWidget);
    expect(find.text(_l10n.reviewRetry), findsNothing);
  });

  testWidgets('a failure to start offers to try again', (tester) async {
    await _pump(
      tester,
      MemoryReviewRepository(items: reviewLibrary(2))
        ..failure = const ReviewLocked(),
    );
    expect(find.text(_l10n.reviewFailureLocked), findsOneWidget);
    expect(find.text(_l10n.reviewRetry), findsOneWidget);
  });

  testWidgets('removing an item puts it in the tray and undo takes it back', (
    tester,
  ) async {
    final repository = MemoryReviewRepository(items: reviewLibrary(3));
    await _pump(tester, repository);
    expect(find.textContaining(_l10n.trayEntry(0, '')), findsOneWidget);
    await tester.tap(_button(_l10n.decisionRemove));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.trayEntry(1, _l10n.sizeUnknown)), findsOneWidget);
    await tester.tap(_button(_l10n.decisionRemove));
    await tester.pumpAndSettle();
    expect(
      find.text(_l10n.trayEntry(2, _l10n.sizeAtLeast(_l10n.sizeMegabytes(1)))),
      findsOneWidget,
    );
    await tester.tap(_button(_l10n.reviewUndo));
    await tester.pumpAndSettle();
    await tester.tap(_button(_l10n.reviewUndo));
    await tester.pumpAndSettle();
    expect(find.textContaining(_l10n.trayEntry(0, '')), findsOneWidget);
    expect(find.text(_l10n.reviewProgress(0, 3)), findsOneWidget);
  });

  testWidgets('deciding every item reaches the end state with the tray', (
    tester,
  ) async {
    await _pump(tester, MemoryReviewRepository(items: reviewLibrary(2)));
    await tester.tap(_button(_l10n.decisionRemove));
    await tester.pumpAndSettle();
    await tester.tap(_button(_l10n.decisionKeep));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.reviewEndTitle), findsOneWidget);
    expect(find.text(_l10n.trayOpen), findsOneWidget);
  });

  testWidgets('a refused decision is shown as a notice and keeps the card', (
    tester,
  ) async {
    final repository = MemoryReviewRepository(items: reviewLibrary(2));
    await _pump(tester, repository);
    repository.unavailable.add('asset-1');
    await tester.tap(_button(_l10n.decisionKeep));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.reviewFailureItemUnavailable), findsOneWidget);
    expect(find.text(_l10n.reviewProgress(0, 2)), findsOneWidget);
  });

  for (final dark in [false, true]) {
    testWidgets('dark=$dark, text scale 2.0, right to left fits', (
      tester,
    ) async {
      await _pump(
        tester,
        MemoryReviewRepository(items: reviewLibrary(3)),
        dark: dark,
        direction: TextDirection.rtl,
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
      expect(find.byType(BrickSwipeDeck<Decision>), findsOneWidget);
    });
  }
}
