// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tray_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TrayController)
final trayControllerProvider = TrayControllerFamily._();

final class TrayControllerProvider
    extends
        $AsyncNotifierProvider<
          TrayController,
          Result<TrayView, ReviewFailure>
        > {
  TrayControllerProvider._({
    required TrayControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'trayControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$trayControllerHash();

  @override
  String toString() {
    return r'trayControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  TrayController create() => TrayController();

  @override
  bool operator ==(Object other) {
    return other is TrayControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$trayControllerHash() => r'fb9ecb664058e3ef533b937bc65a63410da136f9';

final class TrayControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          TrayController,
          AsyncValue<Result<TrayView, ReviewFailure>>,
          Result<TrayView, ReviewFailure>,
          FutureOr<Result<TrayView, ReviewFailure>>,
          String
        > {
  TrayControllerFamily._()
    : super(
        retry: null,
        name: r'trayControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TrayControllerProvider call(String sessionId) =>
      TrayControllerProvider._(argument: sessionId, from: this);

  @override
  String toString() => r'trayControllerProvider';
}

abstract class _$TrayController
    extends $AsyncNotifier<Result<TrayView, ReviewFailure>> {
  late final _$args = ref.$arg as String;
  String get sessionId => _$args;

  FutureOr<Result<TrayView, ReviewFailure>> build(String sessionId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<Result<TrayView, ReviewFailure>>,
              Result<TrayView, ReviewFailure>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Result<TrayView, ReviewFailure>>,
                Result<TrayView, ReviewFailure>
              >,
              AsyncValue<Result<TrayView, ReviewFailure>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
