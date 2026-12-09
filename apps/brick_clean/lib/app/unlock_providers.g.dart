// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unlock_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(unlockStore)
final unlockStoreProvider = UnlockStoreProvider._();

final class UnlockStoreProvider
    extends
        $FunctionalProvider<
          LifetimeUnlockStore,
          LifetimeUnlockStore,
          LifetimeUnlockStore
        >
    with $Provider<LifetimeUnlockStore> {
  UnlockStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unlockStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unlockStoreHash();

  @$internal
  @override
  $ProviderElement<LifetimeUnlockStore> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LifetimeUnlockStore create(Ref ref) {
    return unlockStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LifetimeUnlockStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LifetimeUnlockStore>(value),
    );
  }
}

String _$unlockStoreHash() => r'cf431dd266e37fb6497023543a31997172593f7c';

@ProviderFor(UnlockAction)
final unlockActionProvider = UnlockActionProvider._();

final class UnlockActionProvider
    extends $NotifierProvider<UnlockAction, UnlockAttempt> {
  UnlockActionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unlockActionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unlockActionHash();

  @$internal
  @override
  UnlockAction create() => UnlockAction();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UnlockAttempt value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UnlockAttempt>(value),
    );
  }
}

String _$unlockActionHash() => r'561372e8e40bcb59d67b3dde7828ffcaf21ec2f8';

abstract class _$UnlockAction extends $Notifier<UnlockAttempt> {
  UnlockAttempt build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<UnlockAttempt, UnlockAttempt>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<UnlockAttempt, UnlockAttempt>,
              UnlockAttempt,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
