// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'insights_controllers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(reviewStats)
final reviewStatsProvider = ReviewStatsProvider._();

final class ReviewStatsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Result<ReviewStats, InsightsFailure>>,
          Result<ReviewStats, InsightsFailure>,
          FutureOr<Result<ReviewStats, InsightsFailure>>
        >
    with
        $FutureModifier<Result<ReviewStats, InsightsFailure>>,
        $FutureProvider<Result<ReviewStats, InsightsFailure>> {
  ReviewStatsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reviewStatsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reviewStatsHash();

  @$internal
  @override
  $FutureProviderElement<Result<ReviewStats, InsightsFailure>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Result<ReviewStats, InsightsFailure>> create(Ref ref) {
    return reviewStats(ref);
  }
}

String _$reviewStatsHash() => r'ba1b342f962eeb41630476fba6c5e58a9cda54df';

@ProviderFor(ExportController)
final exportControllerProvider = ExportControllerProvider._();

final class ExportControllerProvider
    extends
        $NotifierProvider<
          ExportController,
          Result<SaveOutcome, InsightsFailure>?
        > {
  ExportControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'exportControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$exportControllerHash();

  @$internal
  @override
  ExportController create() => ExportController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Result<SaveOutcome, InsightsFailure>? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride:
          $SyncValueProvider<Result<SaveOutcome, InsightsFailure>?>(value),
    );
  }
}

String _$exportControllerHash() => r'1af96ac91e08b8c4ebe109048f70411ae2ec3b1b';

abstract class _$ExportController
    extends $Notifier<Result<SaveOutcome, InsightsFailure>?> {
  Result<SaveOutcome, InsightsFailure>? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              Result<SaveOutcome, InsightsFailure>?,
              Result<SaveOutcome, InsightsFailure>?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                Result<SaveOutcome, InsightsFailure>?,
                Result<SaveOutcome, InsightsFailure>?
              >,
              Result<SaveOutcome, InsightsFailure>?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
