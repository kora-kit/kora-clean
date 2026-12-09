import 'dart:async';

import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/library_access/data/library_providers.dart';
import 'package:brick_clean/features/library_access/data/memory_library_repository.dart';
import 'package:brick_clean/features/library_access/data/memory_photo_library_gateway.dart';
import 'package:brick_clean/features/library_access/domain/library_access.dart';
import 'package:brick_clean/features/library_access/domain/library_failure.dart';
import 'package:brick_clean/features/library_access/domain/photo_library_gateway.dart';
import 'package:brick_clean/features/library_access/presentation/library_screen.dart';
import 'package:brick_clean/features/review/data/memory_review_repository.dart';
import 'package:brick_clean/features/review/domain/removal_batch.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_clean/l10n/app_localizations_en.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/library_fixtures.dart';
import '../../support/review_fixtures.dart';

final _l10n = AppLocalizationsEn();

class _PendingGateway extends MemoryPhotoLibraryGateway {
  @override
  Future<LibraryAccess> currentAccess() => Completer<LibraryAccess>().future;
}

class _SlowGateway extends MemoryPhotoLibraryGateway {
  new({super.access, super.items});

  Completer<void>? gate;

  @override
  Future<LibraryPage> readPage({required int index, required int size}) async {
    await gate?.future;
    return await super.readPage(index: index, size: size);
  }
}

Future<void> _pump(
  WidgetTester tester,
  MemoryPhotoLibraryGateway gateway, {
  MemoryLibraryRepository? repository,
  MemoryReviewRepository? review,
  bool dark = false,
  TextDirection direction = TextDirection.ltr,
  double textScale = 1,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...reviewOverrides(repository: review),
        photoLibraryGatewayProvider.overrideWithValue(gateway),
        libraryRepositoryProvider.overrideWithValue(
          repository ?? MemoryLibraryRepository(),
        ),
      ],
      child: MaterialApp(
        theme: dark ? BrickTheme.dark() : BrickTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: Directionality(textDirection: direction, child: child!),
        ),
        home: const LibraryScreen(),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('while access is read a progress indicator is shown', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...reviewOverrides(),
          photoLibraryGatewayProvider.overrideWithValue(_PendingGateway()),
          libraryRepositoryProvider.overrideWithValue(
            MemoryLibraryRepository(),
          ),
        ],
        child: MaterialApp(
          theme: BrickTheme.light(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const LibraryScreen(),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('access is asked for only after the explanation is accepted', (
    tester,
  ) async {
    final gateway = MemoryPhotoLibraryGateway(items: mixedLibrary());
    await _pump(tester, gateway);
    expect(find.text(_l10n.accessExplainerTitle), findsOneWidget);
    expect(gateway.requests, 0);
    await tester.tap(find.text(_l10n.accessContinue));
    await tester.pumpAndSettle();
    expect(gateway.requests, 1);
    expect(find.text(_l10n.libraryPhotos(3)), findsOneWidget);
    expect(find.text(_l10n.libraryVideos(1)), findsOneWidget);
  });

  testWidgets('a commit interrupted before launch waits for access, then '
      'finishes', (tester) async {
    final review = MemoryReviewRepository(items: reviewLibrary(2));
    final session = await startSession(review);
    await review.record(session, 'asset-0', Decision.remove);
    await review.prepare(session);
    final gateway = MemoryPhotoLibraryGateway(
      access: LibraryAccess.denied,
      items: mixedLibrary(),
    );
    await _pump(tester, gateway, review: review);
    expect(find.text(_l10n.pendingCommitMessage), findsOneWidget);
    await tester.tap(find.text(_l10n.accessAskAgain));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.pendingCommitMessage), findsNothing);
    expect(find.text(_l10n.queueNewest), findsOneWidget);
    expect(
      await review.pending(),
      isA<Ok<List<PendingBatch>, Object>>().having(
        (ok) => ok.value,
        'pending',
        isEmpty,
      ),
    );
  });

  testWidgets('denied access offers settings and asking again', (tester) async {
    final gateway = MemoryPhotoLibraryGateway(
      access: LibraryAccess.denied,
      items: mixedLibrary(),
    );
    await _pump(tester, gateway);
    expect(find.text(_l10n.accessDeniedTitle), findsOneWidget);
    await tester.tap(find.text(_l10n.accessOpenSettings));
    expect(gateway.settingsOpened, 1);
    await tester.tap(find.text(_l10n.accessAskAgain));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.libraryPhotos(3)), findsOneWidget);
  });

  testWidgets('access allowed in Settings shows progress, not the denied '
      'message, while a large library is still being read', (tester) async {
    final gateway = _SlowGateway(
      access: LibraryAccess.denied,
      items: mixedLibrary(),
    );
    await _pump(tester, gateway);
    expect(find.text(_l10n.accessDeniedTitle), findsOneWidget);
    final gate = Completer<void>();
    gateway
      ..access = LibraryAccess.full
      ..gate = gate;
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(_l10n.accessDeniedTitle), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    gate.complete();
    await tester.pumpAndSettle();
    expect(find.text(_l10n.libraryPhotos(3)), findsOneWidget);
  });

  testWidgets('restricted access explains itself and offers no request', (
    tester,
  ) async {
    await _pump(
      tester,
      MemoryPhotoLibraryGateway(access: LibraryAccess.restricted),
    );
    expect(find.text(_l10n.accessRestrictedTitle), findsOneWidget);
    expect(find.byType(BrickButton), findsNothing);
  });

  testWidgets('partial access works on the selection and offers to change it', (
    tester,
  ) async {
    final gateway = MemoryPhotoLibraryGateway(
      access: LibraryAccess.partial,
      items: mixedLibrary(photos: 2, videos: 0),
    );
    await _pump(tester, gateway);
    expect(find.text(_l10n.accessPartialMessage), findsOneWidget);
    expect(find.text(_l10n.libraryPhotos(2)), findsOneWidget);
    gateway.items = mixedLibrary(photos: 5, videos: 0);
    await tester.tap(find.text(_l10n.accessChangeSelection));
    await tester.pumpAndSettle();
    expect(gateway.selectionChanges, 1);
    expect(find.text(_l10n.libraryPhotos(5)), findsOneWidget);
  });

  testWidgets('full access shows no partial banner', (tester) async {
    await _pump(
      tester,
      MemoryPhotoLibraryGateway(
        access: LibraryAccess.full,
        items: mixedLibrary(),
      ),
    );
    expect(find.text(_l10n.accessPartialMessage), findsNothing);
  });

  testWidgets('an empty library shows the empty state', (tester) async {
    await _pump(tester, MemoryPhotoLibraryGateway(access: LibraryAccess.full));
    expect(find.text(_l10n.libraryEmptyTitle), findsOneWidget);
  });

  testWidgets('a library change while open is picked up', (tester) async {
    final gateway = MemoryPhotoLibraryGateway(
      access: LibraryAccess.full,
      items: mixedLibrary(),
    );
    await _pump(tester, gateway);
    gateway
      ..items = mixedLibrary(photos: 1)
      ..notifyChange();
    await tester.pumpAndSettle();
    expect(find.text(_l10n.libraryPhotos(1)), findsOneWidget);
  });

  testWidgets('access withdrawn while open empties the library at once', (
    tester,
  ) async {
    final gateway = MemoryPhotoLibraryGateway(
      access: LibraryAccess.full,
      items: mixedLibrary(),
    );
    final repository = MemoryLibraryRepository();
    await _pump(tester, gateway, repository: repository);
    gateway
      ..access = LibraryAccess.denied
      ..notifyChange();
    await tester.pumpAndSettle();
    expect(find.text(_l10n.accessDeniedTitle), findsOneWidget);
    final status = await repository.status();
    final counts = switch (status) {
      Ok(:final value) => value.availablePhotos + value.availableVideos,
      Err() => -1,
    };
    expect(counts, 0);
  });

  testWidgets('a store failure is explained and retry recovers', (
    tester,
  ) async {
    final repository = MemoryLibraryRepository(failure: const LibraryLocked());
    await _pump(
      tester,
      MemoryPhotoLibraryGateway(
        access: LibraryAccess.full,
        items: mixedLibrary(),
      ),
      repository: repository,
    );
    expect(find.text(_l10n.libraryFailureLocked), findsOneWidget);
    repository.failure = null;
    await tester.tap(find.text(_l10n.libraryRetry));
    await tester.pumpAndSettle();
    expect(find.text(_l10n.libraryPhotos(3)), findsOneWidget);
  });

  for (final dark in [false, true]) {
    for (final access in LibraryAccess.values) {
      testWidgets('$access, dark=$dark, text scale 2.0, right to left fits', (
        tester,
      ) async {
        await _pump(
          tester,
          MemoryPhotoLibraryGateway(access: access, items: mixedLibrary()),
          dark: dark,
          direction: TextDirection.rtl,
          textScale: 2,
        );
        expect(tester.takeException(), isNull);
      });
    }
  }
}
