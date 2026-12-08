import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/home/domain/engine_health.dart';
import 'package:brick_clean/features/home/domain/home_failure.dart';
import 'package:brick_clean/features/home/presentation/home_controller.dart';
import 'package:brick_clean/features/home/presentation/home_failure_text.dart';
import 'package:brick_clean/l10n/app_localizations.dart';
import 'package:brick_ui/brick_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final health = ref.watch(homeControllerProvider);
    return BrickScaffold(
      title: l10n.homeTitle,
      body: BrickAsyncView<EngineHealth>(
        state: _loadState(health),
        data: (_, _) => BrickEmptyState(
          icon: Icons.photo_library_outlined,
          title: l10n.homeReadyTitle,
          message: l10n.homeReadyMessage,
        ),
        empty: (_) => BrickEmptyState(
          icon: Icons.photo_library_outlined,
          title: l10n.homeReadyTitle,
        ),
        error: (_, failure) => _HomeError(failure: failure),
      ),
    );
  }
}

class _HomeError extends ConsumerWidget {
  const new({required this.failure});

  final Object failure;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final failure = this.failure;
    return BrickEmptyState(
      icon: Icons.error_outline,
      title: l10n.homeFailure(
        failure is HomeFailure ? failure : const HomeUnexpected('app'),
      ),
      action: BrickButton(
        label: l10n.homeRetry,
        variant: BrickButtonVariant.secondary,
        onPressed: () => ref.read(homeControllerProvider.notifier).reload(),
      ),
    );
  }
}

BrickLoadState<EngineHealth> _loadState(
  AsyncValue<Result<EngineHealth, HomeFailure>> health,
) {
  return switch (health) {
    AsyncData(value: Ok(:final value)) => BrickLoaded(value),
    AsyncData(value: Err(:final failure)) => BrickLoadFailed(failure),
    AsyncError() => const BrickLoadFailed(HomeUnexpected('app.unexpected')),
    AsyncLoading() => const BrickLoading(),
  };
}
