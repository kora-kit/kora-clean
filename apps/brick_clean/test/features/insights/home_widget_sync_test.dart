import 'package:brick_clean/features/insights/data/memory_home_widget_publisher.dart';
import 'package:brick_clean/features/insights/data/memory_insights_repository.dart';
import 'package:brick_clean/features/insights/domain/home_widget_sync.dart';
import 'package:brick_clean/features/insights/domain/insights.dart';
import 'package:brick_clean/features/insights/domain/insights_failure.dart';
import 'package:brick_clean/features/review/data/memory_media_remover.dart';
import 'package:brick_clean/features/review/data/memory_review_repository.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/domain/tray_committer.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/review_fixtures.dart';

const _figures = WidgetFigures(
  year: 2026,
  month: 12,
  left: 40,
  reviewed: 3,
  currentStreak: 2,
);

HomeWidgetSync _sync(
  MemoryInsightsRepository repository,
  MemoryHomeWidgetPublisher publisher, {
  bool seesLibrary = true,
}) => HomeWidgetSync(
  repository,
  publisher,
  now: () => DateTime(2026, 12, 9),
  seesLibrary: () async => seesLibrary,
);

void main() {
  test('with library access the widget gets the current figures', () async {
    final publisher = MemoryHomeWidgetPublisher();
    await _sync(
      MemoryInsightsRepository(figures: _figures),
      publisher,
    ).refresh();
    expect(publisher.published, [_figures]);
  });

  test('without library access the widget is cleared to neutral', () async {
    final repository = MemoryInsightsRepository(figures: _figures);
    final publisher = MemoryHomeWidgetPublisher();
    await _sync(repository, publisher, seesLibrary: false).refresh();
    expect(publisher.published, [null]);
    expect(repository.asked, isEmpty);
  });

  test('figures that cannot be read clear the widget to neutral', () async {
    final publisher = MemoryHomeWidgetPublisher();
    await _sync(
      MemoryInsightsRepository()..failure = const InsightsLocked(),
      publisher,
    ).refresh();
    expect(publisher.published, [null]);
  });

  test(
    'the widget refreshes after a settled batch, not a refused one',
    () async {
      final items = reviewLibrary(3);
      final repository = MemoryReviewRepository(items: items);
      final remover = MemoryMediaRemover(
        library: items.map((item) => item.platformId),
      );
      var refreshed = 0;
      final committer = TrayCommitter(
        repository,
        remover,
        onSettled: () async => refreshed++,
      );
      final session = await startSession(
        repository,
        queue: const ReviewQueue.oldest(),
      );
      await committer.commit(session);
      expect(refreshed, 0);
      await repository.record(session, 'asset-0', Decision.remove);
      await committer.commit(session);
      expect(refreshed, 1);
    },
  );
}
