import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/library_access/domain/library_access.dart';
import 'package:brick_clean/features/library_access/domain/library_failure.dart';
import 'package:brick_clean/features/library_access/domain/library_view.dart';
import 'package:brick_clean/features/library_access/presentation/library_controller.dart';
import 'package:brick_clean/features/library_access/presentation/library_failure_text.dart';
import 'package:brick_clean/features/library_access/presentation/library_states.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class LibraryScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final library = ref.watch(libraryControllerProvider);
    final view = switch (library) {
      AsyncData(value: Ok(:final value)) => value,
      _ => null,
    };
    return _ResumeListener(
      child: BrickScaffold(
        title: l10n.homeTitle,
        largeTitle: true,
        banner: switch (view) {
          LibraryView(pendingCommits: > 0) => BrickStatusBanner(
            message: l10n.pendingCommitMessage,
            icon: Icons.hourglass_top,
          ),
          LibraryView(access: LibraryAccess.partial) =>
            const PartialAccessBanner(),
          _ => null,
        },
        body: BrickAsyncView<LibraryView>(
          state: _loadState(library),
          isEmpty: (value) =>
              value.access.seesLibrary &&
              value.status.availablePhotos + value.status.availableVideos == 0,
          data: (_, value) => switch (value.access) {
            LibraryAccess.notAsked => const AccessExplainer(),
            LibraryAccess.denied => const AccessDenied(),
            LibraryAccess.restricted => const AccessRestricted(),
            LibraryAccess.partial ||
            LibraryAccess.full => LibrarySummary(status: value.status),
          },
          empty: (_) => BrickEmptyState(
            icon: Icons.photo_library_outlined,
            title: l10n.libraryEmptyTitle,
            message: l10n.libraryEmptyMessage,
          ),
          error: (_, failure) => _LibraryError(failure: failure),
        ),
      ),
    );
  }
}

class _ResumeListener extends ConsumerStatefulWidget {
  const new({required this.child});

  final Widget child;

  @override
  ConsumerState<_ResumeListener> createState() => _ResumeListenerState();
}

class _ResumeListenerState extends ConsumerState<_ResumeListener> {
  late final AppLifecycleListener _listener;

  @override
  void initState() {
    super.initState();
    _listener = AppLifecycleListener(
      onResume: () => ref.read(libraryControllerProvider.notifier).reload(),
    );
  }

  @override
  void dispose() {
    _listener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class _LibraryError extends ConsumerWidget {
  const new({required this.failure});

  final Object failure;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final failure = this.failure;
    return BrickEmptyState(
      icon: Icons.error_outline,
      title: l10n.libraryFailure(
        failure is LibraryFailure ? failure : const LibraryUnexpected('app'),
      ),
      action: BrickButton(
        label: l10n.libraryRetry,
        variant: BrickButtonVariant.secondary,
        onPressed: () => ref.read(libraryControllerProvider.notifier).reload(),
      ),
    );
  }
}

BrickLoadState<LibraryView> _loadState(
  AsyncValue<Result<LibraryView, LibraryFailure>> library,
) {
  return switch (library) {
    AsyncValue(isLoading: true, value: Ok(:final value)?)
        when !value.access.seesLibrary =>
      const BrickLoading(),
    AsyncData(value: Ok(:final value)) => BrickLoaded(value),
    AsyncData(value: Err(:final failure)) => BrickLoadFailed(failure),
    AsyncError() => const BrickLoadFailed(LibraryUnexpected('app.unexpected')),
    AsyncLoading() => const BrickLoading(),
  };
}
