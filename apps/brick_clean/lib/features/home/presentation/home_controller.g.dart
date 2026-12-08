// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HomeController)
final homeControllerProvider = HomeControllerProvider._();

final class HomeControllerProvider
    extends
        $AsyncNotifierProvider<
          HomeController,
          Result<EngineHealth, HomeFailure>
        > {
  HomeControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeControllerHash();

  @$internal
  @override
  HomeController create() => HomeController();
}

String _$homeControllerHash() => r'746b221f8a1b86806dcc3fc4ad7003a8dd1fcfcf';

abstract class _$HomeController
    extends $AsyncNotifier<Result<EngineHealth, HomeFailure>> {
  FutureOr<Result<EngineHealth, HomeFailure>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<Result<EngineHealth, HomeFailure>>,
              Result<EngineHealth, HomeFailure>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Result<EngineHealth, HomeFailure>>,
                Result<EngineHealth, HomeFailure>
              >,
              AsyncValue<Result<EngineHealth, HomeFailure>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
