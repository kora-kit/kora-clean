// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'engine_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(databaseKeyStore)
final databaseKeyStoreProvider = DatabaseKeyStoreProvider._();

final class DatabaseKeyStoreProvider
    extends
        $FunctionalProvider<
          DatabaseKeyStore,
          DatabaseKeyStore,
          DatabaseKeyStore
        >
    with $Provider<DatabaseKeyStore> {
  DatabaseKeyStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'databaseKeyStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$databaseKeyStoreHash();

  @$internal
  @override
  $ProviderElement<DatabaseKeyStore> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DatabaseKeyStore create(Ref ref) {
    return databaseKeyStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DatabaseKeyStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DatabaseKeyStore>(value),
    );
  }
}

String _$databaseKeyStoreHash() => r'7d62ddbdc115ff99c4bb2700acd9ef793b48ccea';

@ProviderFor(cleanEngine)
final cleanEngineProvider = CleanEngineProvider._();

final class CleanEngineProvider
    extends
        $FunctionalProvider<
          AsyncValue<CleanEngine>,
          CleanEngine,
          FutureOr<CleanEngine>
        >
    with $FutureModifier<CleanEngine>, $FutureProvider<CleanEngine> {
  CleanEngineProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cleanEngineProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cleanEngineHash();

  @$internal
  @override
  $FutureProviderElement<CleanEngine> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CleanEngine> create(Ref ref) {
    return cleanEngine(ref);
  }
}

String _$cleanEngineHash() => r'460b1de47ee3aa4e08e6db05b869be0b2e3e2163';
