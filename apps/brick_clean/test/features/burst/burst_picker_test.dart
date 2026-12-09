import 'dart:async';

import 'package:brick_clean/features/burst/data/memory_burst.dart';
import 'package:brick_clean/features/burst/domain/burst.dart';
import 'package:brick_clean/features/burst/domain/burst_failure.dart';
import 'package:brick_clean/features/burst/presentation/burst_controller.dart';
import 'package:brick_clean/features/burst/presentation/burst_picker_screen.dart';
import 'package:brick_clean/features/easy_wins/data/easy_wins_providers.dart';
import 'package:brick_clean/features/easy_wins/data/memory_media_reader.dart';
import 'package:brick_clean/features/library_access/domain/library_item.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_clean/l10n/app_localizations_en.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/convert_fixtures.dart';
import '../../support/review_fixtures.dart';

final _l10n = AppLocalizationsEn();

const _target = BurstTarget(
  sessionId: 's',
  assetId: 'burst',
  platformId: 'pburst',
);

ReviewItem _photo(String id) => ReviewItem(
  assetId: id,
  platformId: 'p$id',
  kind: MediaKind.photo,
  capturedAt: DateTime.utc(2026, 11, 2),
  onDevice: true,
);

BurstFrameInfo _info(String id, {bool picked = false}) => BurstFrameInfo(
  platformId: id,
  userPicked: picked,
  capturedAt: DateTime.utc(2026, 11, 2),
  width: 40,
  height: 30,
);

final _picker = BurstPickerData(
  representative: _photo('burst'),
  frames: [
    BurstChoice(item: _photo('f1'), userPicked: true, suggestKeep: true),
    BurstChoice(item: _photo('f2'), userPicked: false, suggestKeep: false),
    BurstChoice(item: _photo('f3'), userPicked: false, suggestKeep: false),
  ],
  bestShot: 'f1',
);

const _frames = MemoryBurstFrameSource({'pburst': []});

Future<GoRouter> _pump(
  WidgetTester tester,
  MemoryBurstRepository bursts, {
  MemoryBurstFrameSource frames = _frames,
  bool dark = false,
  TextDirection direction = TextDirection.ltr,
  double textScale = 1,
}) async {
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SizedBox.shrink(),
        routes: [
          GoRoute(
            path: 'burst',
            builder: (context, state) =>
                const BurstPickerScreen(target: _target),
          ),
        ],
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...reviewOverrides(
          convert: convertOverrides(bursts: bursts, frames: frames),
        ),
        mediaReaderProvider.overrideWithValue(MemoryMediaReader()),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        theme: dark ? BrickTheme.dark() : BrickTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: Directionality(textDirection: direction, child: child!),
        ),
      ),
    ),
  );
  unawaited(router.push<bool>('/burst'));
  await tester.pumpAndSettle();
  return router;
}

void main() {
  testWidgets('suggested removals start selected and every toggle changes '
      'what is sent to the tray', (tester) async {
    final bursts = MemoryBurstRepository(picker: _picker);
    await _pump(
      tester,
      bursts,
      frames: MemoryBurstFrameSource({
        'pburst': [_info('pf1', picked: true), _info('pf2'), _info('pf3')],
      }),
    );
    expect(bursts.opened.single.map((s) => s.info.platformId), [
      'pf1',
      'pf2',
      'pf3',
    ]);
    expect(find.text(_l10n.burstBestShot), findsOneWidget);
    expect(find.text(_l10n.burstAccept(2)), findsOneWidget);
    await tester.tap(
      find.bySemanticsLabel(_l10n.burstFrameLabel(2, _l10n.burstRemove)),
    );
    await tester.pumpAndSettle();
    expect(find.text(_l10n.burstAccept(1)), findsOneWidget);
    await tester.tap(find.text(_l10n.burstAccept(1)));
    await tester.pumpAndSettle();
    expect(bursts.resolved.single, ['f3']);
    expect(find.byType(BurstPickerScreen), findsNothing);
  });

  testWidgets('frames that cannot be read show a reason, never placeholder '
      'frames', (tester) async {
    final bursts = MemoryBurstRepository(picker: _picker);
    await _pump(tester, bursts, frames: const MemoryBurstFrameSource({}));
    expect(find.text(_l10n.burstUnavailable), findsOneWidget);
    expect(bursts.opened, isEmpty);
  });

  testWidgets('a burst already marked remove explains that every frame goes '
      'with it', (tester) async {
    await _pump(
      tester,
      MemoryBurstRepository(
        failure: const BurstRefused(BurstRefusal.decidedRemove),
      ),
    );
    expect(find.text(_l10n.burstDecidedRemove), findsOneWidget);
  });

  testWidgets('a burst with no other frames shows an empty state', (
    tester,
  ) async {
    await _pump(
      tester,
      MemoryBurstRepository(
        picker: BurstPickerData(representative: _photo('burst'), frames: []),
      ),
    );
    expect(find.text(_l10n.burstNoFrames), findsOneWidget);
  });

  for (final dark in [false, true]) {
    testWidgets('the picker renders at text scale 2, right to left, '
        'dark $dark', (tester) async {
      await _pump(
        tester,
        MemoryBurstRepository(picker: _picker),
        dark: dark,
        direction: TextDirection.rtl,
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
      expect(find.text(_l10n.burstExplain), findsOneWidget);
    });
  }
}
