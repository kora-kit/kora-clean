import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/app/review_route.dart';
import 'package:brick_clean/features/review/data/memory_album_source.dart';
import 'package:brick_clean/features/review/data/memory_media_remover.dart';
import 'package:brick_clean/features/review/data/memory_review_repository.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/domain/review_snapshot.dart';
import 'package:brick_clean/features/review/presentation/month_list.dart';
import 'package:brick_clean/features/review/presentation/review_screen.dart';
import 'package:brick_clean/features/review/presentation/tray_screen.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_clean/l10n/app_localizations_en.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/review_fixtures.dart';

final _l10n = AppLocalizationsEn();

const _newest = ReviewTarget(
  queue: ReviewQueue.newest(),
  filter: MediaFilter.all,
);

Future<void> _pump(
  WidgetTester tester,
  Widget home, {
  MemoryReviewRepository? repository,
  MemoryMediaRemover? remover,
  MemoryAlbumSource? albums,
}) async {
  tester.view.physicalSize = const Size(1200, 2400);
  addTearDown(tester.view.resetPhysicalSize);
  await tester.pumpWidget(
    ProviderScope(
      overrides: reviewOverrides(
        repository: repository,
        remover: remover,
        albums: albums,
      ),
      child: MaterialApp(
        theme: BrickTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Finder _button(String label) =>
    find.widgetWithText(BrickButton, label).hitTestable();

Finder _tile(int index) => find.bySemanticsLabel(
  RegExp(
    '${index.isOdd ? _l10n.kindVideo : _l10n.kindPhoto}, '
    '${DateFormatter.medium(_day(index))}',
  ),
);

DateTime _day(int index) =>
    DateTime.utc(2026, 11, 2).add(Duration(days: index));

abstract final class DateFormatter {
  static String medium(DateTime date) =>
      const DefaultMaterialLocalizations().formatMediumDate(date.toLocal());
}

void main() {
  testWidgets('one undo puts back every item of a bulk action', (tester) async {
    final repository = MemoryReviewRepository(items: reviewLibrary(6));
    await _pump(
      tester,
      const ReviewScreen(target: _newest),
      repository: repository,
    );
    await tester.tap(find.text(_l10n.reviewShowGrid));
    await tester.pumpAndSettle();
    await tester.tap(_button(_l10n.gridSelectAll));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.gridSelected(6)), findsOneWidget);
    await tester.tap(_button(_l10n.decisionRemove));
    await tester.pumpAndSettle();
    expect(_tile(0), findsNothing);
    await tester.tap(_button(_l10n.reviewUndo));
    await tester.pumpAndSettle();
    for (var i = 0; i < 6; i++) {
      expect(_tile(i), findsOneWidget);
    }
    expect(find.text(_l10n.gridSelected(0)), findsOneWidget);
  });

  testWidgets('dragging across tiles selects them and keep leaves the rest', (
    tester,
  ) async {
    final repository = MemoryReviewRepository(items: reviewLibrary(6));
    await _pump(
      tester,
      const ReviewScreen(target: _newest),
      repository: repository,
    );
    await tester.tap(find.text(_l10n.reviewShowGrid));
    await tester.pumpAndSettle();
    final gesture = await tester.startGesture(tester.getCenter(_tile(5)));
    await tester.pump(kLongPressTimeout + kPressTimeout);
    await gesture.moveTo(tester.getCenter(_tile(4)));
    await tester.pump();
    await gesture.up();
    await tester.pumpAndSettle();
    expect(find.text(_l10n.gridSelected(2)), findsOneWidget);
    await tester.tap(_button(_l10n.decisionKeep));
    await tester.pumpAndSettle();
    expect(_tile(5), findsNothing);
    expect(_tile(4), findsNothing);
    expect(_tile(3), findsOneWidget);
  });

  testWidgets('an album queue reviews only its members', (tester) async {
    await _pump(
      tester,
      const ReviewScreen(
        target: ReviewTarget(
          queue: ReviewQueue.album(albumId: 'trip/1'),
          filter: MediaFilter.all,
        ),
      ),
      repository: MemoryReviewRepository(items: reviewLibrary(6)),
      albums: MemoryAlbumSource(
        albums: {
          'trip/1': ('Trip', ['p1', 'p3']),
        },
      ),
    );
    expect(find.text(_l10n.reviewProgress(0, 2)), findsOneWidget);
  });

  testWidgets('an album that no longer exists says so', (tester) async {
    await _pump(
      tester,
      const ReviewScreen(
        target: ReviewTarget(
          queue: ReviewQueue.album(albumId: 'gone'),
          filter: MediaFilter.all,
        ),
      ),
      repository: MemoryReviewRepository(items: reviewLibrary(6)),
    );
    expect(find.text(_l10n.reviewFailureAlbumGone), findsOneWidget);
  });

  testWidgets('a chosen batch size removes that many and keeps the rest', (
    tester,
  ) async {
    final items = reviewLibrary(12);
    final repository = MemoryReviewRepository(items: items);
    final remover = MemoryMediaRemover(
      library: items.map((item) => item.platformId),
    );
    final session = await startSession(repository);
    for (final item in items) {
      await repository.record(session, item.assetId, Decision.remove);
    }
    await _pump(
      tester,
      TrayScreen(sessionId: session),
      repository: repository,
      remover: remover,
    );
    await tester.tap(find.text(_l10n.trayBatchSizeOption(10)));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.trayBatchLeft(2)), findsOneWidget);
    await tester.tap(_button(_l10n.trayCommit(10)));
    await tester.pumpAndSettle();
    await tester.tap(_button(_l10n.trayConfirm));
    await tester.pumpAndSettle();
    final tray = switch (await repository.trayItems(session)) {
      Ok(:final value) => value,
      Err() => const <ReviewItem>[],
    };
    expect(tray, hasLength(2));
  });

  testWidgets('months are listed newest first with what is left', (
    tester,
  ) async {
    final repository = MemoryReviewRepository()
      ..monthCounts.addAll(const [
        MonthCount(year: 2026, month: 11, left: 3),
        MonthCount(year: 2026, month: 2, left: 0),
      ]);
    await _pump(
      tester,
      const Material(
        child: SingleChildScrollView(child: MonthList(filter: MediaFilter.all)),
      ),
      repository: repository,
    );
    final november = tester.getTopLeft(find.text(_l10n.monthLeft(3)));
    final february = tester.getTopLeft(find.text(_l10n.monthLeft(0)));
    expect(november.dy, lessThan(february.dy));
  });

  test('this-day and album routes survive encoding', () {
    for (final queue in const [
      ReviewQueue.thisDay(year: 2026, month: 2, day: 29, offsetMinutes: -330),
      ReviewQueue.album(albumId: 'A1B2/L0/040'),
      ReviewQueue.setAside(),
    ]) {
      final target = ReviewTarget(queue: queue, filter: MediaFilter.photos);
      final segments = Uri.parse(ReviewRoute.encode(target)).pathSegments;
      expect(ReviewRoute.decode(segments[1], segments[2]), target);
    }
  });
}
