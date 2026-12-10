// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_grid_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ReviewGridMode)
final reviewGridModeProvider = ReviewGridModeFamily._();

final class ReviewGridModeProvider
    extends $NotifierProvider<ReviewGridMode, bool> {
  ReviewGridModeProvider._({
    required ReviewGridModeFamily super.from,
    required ReviewTarget super.argument,
  }) : super(
         retry: null,
         name: r'reviewGridModeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$reviewGridModeHash();

  @override
  String toString() {
    return r'reviewGridModeProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ReviewGridMode create() => ReviewGridMode();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ReviewGridModeProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$reviewGridModeHash() => r'6647df6b8fba9e075e75b7242cf0679bb41c8406';

final class ReviewGridModeFamily extends $Family
    with $ClassFamilyOverride<ReviewGridMode, bool, bool, bool, ReviewTarget> {
  ReviewGridModeFamily._()
    : super(
        retry: null,
        name: r'reviewGridModeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ReviewGridModeProvider call(ReviewTarget target) =>
      ReviewGridModeProvider._(argument: target, from: this);

  @override
  String toString() => r'reviewGridModeProvider';
}

abstract class _$ReviewGridMode extends $Notifier<bool> {
  late final _$args = ref.$arg as ReviewTarget;
  ReviewTarget get target => _$args;

  bool build(ReviewTarget target);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(ReviewGridController)
final reviewGridControllerProvider = ReviewGridControllerFamily._();

final class ReviewGridControllerProvider
    extends
        $AsyncNotifierProvider<
          ReviewGridController,
          Result<GridState, ReviewFailure>
        > {
  ReviewGridControllerProvider._({
    required ReviewGridControllerFamily super.from,
    required ReviewTarget super.argument,
  }) : super(
         retry: null,
         name: r'reviewGridControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$reviewGridControllerHash();

  @override
  String toString() {
    return r'reviewGridControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ReviewGridController create() => ReviewGridController();

  @override
  bool operator ==(Object other) {
    return other is ReviewGridControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$reviewGridControllerHash() =>
    r'e0b55193e8336006fa4e7c44af2c0c80972b3504';

final class ReviewGridControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ReviewGridController,
          AsyncValue<Result<GridState, ReviewFailure>>,
          Result<GridState, ReviewFailure>,
          FutureOr<Result<GridState, ReviewFailure>>,
          ReviewTarget
        > {
  ReviewGridControllerFamily._()
    : super(
        retry: null,
        name: r'reviewGridControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ReviewGridControllerProvider call(ReviewTarget target) =>
      ReviewGridControllerProvider._(argument: target, from: this);

  @override
  String toString() => r'reviewGridControllerProvider';
}

abstract class _$ReviewGridController
    extends $AsyncNotifier<Result<GridState, ReviewFailure>> {
  late final _$args = ref.$arg as ReviewTarget;
  ReviewTarget get target => _$args;

  FutureOr<Result<GridState, ReviewFailure>> build(ReviewTarget target);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<Result<GridState, ReviewFailure>>,
              Result<GridState, ReviewFailure>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Result<GridState, ReviewFailure>>,
                Result<GridState, ReviewFailure>
              >,
              AsyncValue<Result<GridState, ReviewFailure>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
