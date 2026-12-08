import 'dart:async';

import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/home/data/home_providers.dart';
import 'package:brick_clean/features/home/data/memory_home_repository.dart';
import 'package:brick_clean/features/home/domain/engine_health.dart';
import 'package:brick_clean/features/home/domain/home_failure.dart';
import 'package:brick_clean/features/home/domain/home_repository.dart';
import 'package:brick_clean/features/home/presentation/home_screen.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_clean/l10n/app_localizations_en.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

final _l10n = AppLocalizationsEn();

class _PendingHomeRepository implements HomeRepository {
  final _never = Completer<Result<EngineHealth, HomeFailure>>();

  @override
  Future<Result<EngineHealth, HomeFailure>> checkEngine() => _never.future;
}

Future<void> _pump(
  WidgetTester tester,
  HomeRepository repository, {
  ThemeData? theme,
  TextDirection direction = TextDirection.ltr,
  double textScale = 1,
}) {
  return tester.pumpWidget(
    ProviderScope(
      overrides: [homeRepositoryProvider.overrideWithValue(repository)],
      child: MaterialApp(
        theme: theme ?? BrickTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: Directionality(textDirection: direction, child: child!),
        ),
        home: const HomeScreen(),
      ),
    ),
  );
}

void main() {
  testWidgets('while the engine opens a progress indicator is shown', (
    tester,
  ) async {
    await _pump(tester, _PendingHomeRepository());
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text(_l10n.homeReadyTitle), findsNothing);
  });

  testWidgets('an open engine shows that nothing is ready to review', (
    tester,
  ) async {
    await _pump(tester, MemoryHomeRepository());
    await tester.pumpAndSettle();
    expect(find.text(_l10n.homeReadyTitle), findsOneWidget);
    expect(find.text(_l10n.homeReadyMessage), findsOneWidget);
  });

  testWidgets('a locked store is explained and retry recovers', (tester) async {
    final repository = MemoryHomeRepository(failure: const HomeLocked());
    await _pump(tester, repository);
    await tester.pumpAndSettle();
    expect(find.text(_l10n.homeFailureLocked), findsOneWidget);
    repository.failure = null;
    await tester.tap(find.text(_l10n.homeRetry));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.homeReadyTitle), findsOneWidget);
  });

  testWidgets('data written by a newer version is named as such', (
    tester,
  ) async {
    await _pump(tester, MemoryHomeRepository(failure: const HomeNewerData()));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.homeFailureNewerData), findsOneWidget);
  });

  for (final dark in [false, true]) {
    testWidgets(
      'dark=$dark at text scale 2.0 right to left the error state fits',
      (tester) async {
        await _pump(
          tester,
          MemoryHomeRepository(failure: const HomeUnexpected('storage.sqlite')),
          theme: dark ? BrickTheme.dark() : BrickTheme.light(),
          direction: TextDirection.rtl,
          textScale: 2,
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(
          find.text(_l10n.homeFailureUnexpected('storage.sqlite')),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'dark=$dark at text scale 2.0 right to left the ready state fits',
      (tester) async {
        await _pump(
          tester,
          MemoryHomeRepository(),
          theme: dark ? BrickTheme.dark() : BrickTheme.light(),
          direction: TextDirection.rtl,
          textScale: 2,
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.text(_l10n.homeReadyTitle), findsOneWidget);
      },
    );
  }
}
