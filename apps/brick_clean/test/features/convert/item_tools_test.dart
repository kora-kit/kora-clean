import 'package:brick_clean/features/convert/data/memory_conversion_repository.dart';
import 'package:brick_clean/features/convert/data/memory_media_converter.dart';
import 'package:brick_clean/features/convert/domain/conversion.dart';
import 'package:brick_clean/features/convert/domain/conversion_failure.dart';
import 'package:brick_clean/features/library_access/domain/library_item.dart';
import 'package:brick_clean/features/review/data/memory_review_repository.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/features/review/domain/review_queue.dart';
import 'package:brick_clean/features/review/presentation/review_screen.dart';
import 'package:brick_clean/features/review/presentation/review_text.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_clean/l10n/app_localizations_en.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/convert_fixtures.dart';
import '../../support/review_fixtures.dart';

final _l10n = AppLocalizationsEn();

const _target = ReviewTarget(
  queue: ReviewQueue.newest(),
  filter: MediaFilter.all,
);

ReviewItem _video({bool onDevice = true}) => ReviewItem(
  assetId: 'asset-v',
  platformId: 'pv',
  kind: MediaKind.video,
  capturedAt: DateTime.utc(2026, 11, 2),
  onDevice: onDevice,
  byteSize: 400000000,
);

Future<void> _pump(
  WidgetTester tester,
  ReviewItem item, {
  MemoryConversionRepository? repository,
  MemoryMediaConverter? converter,
  double textScale = 1,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      key: UniqueKey(),
      overrides: reviewOverrides(
        repository: MemoryReviewRepository(items: [item]),
        convert: convertOverrides(
          tools: allTools,
          repository: repository,
          converter: converter,
        ),
      ),
      child: MaterialApp(
        theme: BrickTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: const ReviewScreen(target: _target),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Finder _button(String label) =>
    find.widgetWithText(BrickButton, label).hitTestable();

void main() {
  testWidgets('only a video stored on this device offers to be made smaller', (
    tester,
  ) async {
    await _pump(tester, _video(onDevice: false));
    expect(find.text(_l10n.toolCompressVideo), findsNothing);
    await _pump(tester, _video());
    expect(_button(_l10n.toolCompressVideo), findsOneWidget);
  });

  testWidgets('the sheet states the estimate, the trash step and the '
      'metadata rule before anything is written', (tester) async {
    final converter = MemoryMediaConverter(
      outcome: const ConverterWritten(platformId: 'new', byteSize: 1),
      library: const {'new': 100000000},
    );
    await _pump(tester, _video(), converter: converter, textScale: 2);
    await tester.tap(_button(_l10n.toolCompressVideo));
    await tester.pumpAndSettle();
    expect(
      find.text(
        _l10n.convertEstimateSizes(
          _l10n.bytes(400000000),
          _l10n.bytes(120000000),
        ),
      ),
      findsOneWidget,
    );
    expect(find.text(_l10n.convertTrashNote), findsOneWidget);
    expect(find.text(_l10n.convertVideoMetadata), findsOneWidget);
    expect(converter.converted, isEmpty);
    await tester.ensureVisible(find.text(_l10n.convertVideoStart));
    await tester.pumpAndSettle();
    await tester.tap(_button(_l10n.convertVideoStart));
    await tester.pumpAndSettle();
    expect(converter.converted, ['pv']);
    expect(find.text(_l10n.convertDone), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the new copy is not protected until the user asks, and then '
      'the sheet says so', (tester) async {
    final repository = MemoryConversionRepository();
    final converter = MemoryMediaConverter(
      outcome: const ConverterWritten(platformId: 'new', byteSize: 1),
      library: const {'new': 100000000},
    );
    await _pump(tester, _video(), repository: repository, converter: converter);
    await tester.tap(_button(_l10n.toolCompressVideo));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(_l10n.convertVideoStart));
    await tester.pumpAndSettle();
    await tester.tap(_button(_l10n.convertVideoStart));
    await tester.pumpAndSettle();
    expect(repository.protectedPlans, isEmpty);
    await tester.ensureVisible(find.text(_l10n.convertProtect));
    await tester.pumpAndSettle();
    await tester.tap(_button(_l10n.convertProtect));
    await tester.pumpAndSettle();
    expect(repository.protectedPlans, hasLength(1));
    expect(find.text(_l10n.convertProtectWhenSynced), findsOneWidget);
    expect(find.text(_l10n.convertProtect), findsNothing);
  });

  testWidgets('a refused plan says why and offers no way to start', (
    tester,
  ) async {
    await _pump(
      tester,
      _video(),
      repository: MemoryConversionRepository(
        planFailure: const ConversionRefused(ConversionRefusal.littleToGain),
      ),
    );
    await tester.tap(_button(_l10n.toolCompressVideo));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.convertRefusedLittleToGain), findsOneWidget);
    expect(find.text(_l10n.convertVideoStart), findsNothing);
  });

  testWidgets('a running conversion shows progress and can be stopped', (
    tester,
  ) async {
    final converter = MemoryMediaConverter();
    await _pump(tester, _video(), converter: converter);
    await tester.tap(_button(_l10n.toolCompressVideo));
    await tester.pumpAndSettle();
    await tester.tap(_button(_l10n.convertVideoStart));
    await tester.pump();
    converter.report(0.5);
    await tester.pump();
    expect(find.text(_l10n.convertRunning), findsOneWidget);
    await tester.tap(_button(_l10n.convertCancel));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.convertCancelled), findsOneWidget);
  });
}
