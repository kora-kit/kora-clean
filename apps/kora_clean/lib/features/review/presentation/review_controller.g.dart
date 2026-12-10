// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ReviewController)
final reviewControllerProvider = ReviewControllerFamily._();

final class ReviewControllerProvider
    extends
        $AsyncNotifierProvider<
          ReviewController,
          Result<ReviewView, ReviewFailure>
        > {
  ReviewControllerProvider._({
    required ReviewControllerFamily super.from,
    required ReviewTarget super.argument,
  }) : super(
         retry: null,
         name: r'reviewControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$reviewControllerHash();

  @override
  String toString() {
    return r'reviewControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ReviewController create() => ReviewController();

  @override
  bool operator ==(Object other) {
    return other is ReviewControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$reviewControllerHash() => r'906a399ac6586dad295af87f45cb6f9555481965';

final class ReviewControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ReviewController,
          AsyncValue<Result<ReviewView, ReviewFailure>>,
          Result<ReviewView, ReviewFailure>,
          FutureOr<Result<ReviewView, ReviewFailure>>,
          ReviewTarget
        > {
  ReviewControllerFamily._()
    : super(
        retry: null,
        name: r'reviewControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ReviewControllerProvider call(ReviewTarget target) =>
      ReviewControllerProvider._(argument: target, from: this);

  @override
  String toString() => r'reviewControllerProvider';
}

abstract class _$ReviewController
    extends $AsyncNotifier<Result<ReviewView, ReviewFailure>> {
  late final _$args = ref.$arg as ReviewTarget;
  ReviewTarget get target => _$args;

  FutureOr<Result<ReviewView, ReviewFailure>> build(ReviewTarget target);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<Result<ReviewView, ReviewFailure>>,
              Result<ReviewView, ReviewFailure>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Result<ReviewView, ReviewFailure>>,
                Result<ReviewView, ReviewFailure>
              >,
              AsyncValue<Result<ReviewView, ReviewFailure>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
