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
    r'44b5a7484c027c925b8c5f7972560d03eaf7f9ab';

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
