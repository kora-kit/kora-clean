// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'burst_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BurstController)
final burstControllerProvider = BurstControllerFamily._();

final class BurstControllerProvider
    extends
        $AsyncNotifierProvider<
          BurstController,
          Result<BurstView, BurstFailure>
        > {
  BurstControllerProvider._({
    required BurstControllerFamily super.from,
    required BurstTarget super.argument,
  }) : super(
         retry: null,
         name: r'burstControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$burstControllerHash();

  @override
  String toString() {
    return r'burstControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  BurstController create() => BurstController();

  @override
  bool operator ==(Object other) {
    return other is BurstControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$burstControllerHash() => r'e19f829da3fa3e27a8b6ba2842814b9796f3e147';

final class BurstControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          BurstController,
          AsyncValue<Result<BurstView, BurstFailure>>,
          Result<BurstView, BurstFailure>,
          FutureOr<Result<BurstView, BurstFailure>>,
          BurstTarget
        > {
  BurstControllerFamily._()
    : super(
        retry: null,
        name: r'burstControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  BurstControllerProvider call(BurstTarget target) =>
      BurstControllerProvider._(argument: target, from: this);

  @override
  String toString() => r'burstControllerProvider';
}

abstract class _$BurstController
    extends $AsyncNotifier<Result<BurstView, BurstFailure>> {
  late final _$args = ref.$arg as BurstTarget;
  BurstTarget get target => _$args;

  FutureOr<Result<BurstView, BurstFailure>> build(BurstTarget target);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<Result<BurstView, BurstFailure>>,
              Result<BurstView, BurstFailure>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Result<BurstView, BurstFailure>>,
                Result<BurstView, BurstFailure>
              >,
              AsyncValue<Result<BurstView, BurstFailure>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
