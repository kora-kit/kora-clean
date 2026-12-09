// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'easy_wins_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(EasyWinsController)
final easyWinsControllerProvider = EasyWinsControllerProvider._();

final class EasyWinsControllerProvider
    extends
        $AsyncNotifierProvider<
          EasyWinsController,
          Result<EasyWinsView, EasyWinsFailure>
        > {
  EasyWinsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'easyWinsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$easyWinsControllerHash();

  @$internal
  @override
  EasyWinsController create() => EasyWinsController();
}

String _$easyWinsControllerHash() =>
    r'b3afa995be92123d28b5f93b74ac4352f710fa75';

abstract class _$EasyWinsController
    extends $AsyncNotifier<Result<EasyWinsView, EasyWinsFailure>> {
  FutureOr<Result<EasyWinsView, EasyWinsFailure>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<Result<EasyWinsView, EasyWinsFailure>>,
              Result<EasyWinsView, EasyWinsFailure>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Result<EasyWinsView, EasyWinsFailure>>,
                Result<EasyWinsView, EasyWinsFailure>
              >,
              AsyncValue<Result<EasyWinsView, EasyWinsFailure>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
