// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'burst_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(burstRepository)
final burstRepositoryProvider = BurstRepositoryProvider._();

final class BurstRepositoryProvider
    extends
        $FunctionalProvider<BurstRepository, BurstRepository, BurstRepository>
    with $Provider<BurstRepository> {
  BurstRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'burstRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$burstRepositoryHash();

  @$internal
  @override
  $ProviderElement<BurstRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BurstRepository create(Ref ref) {
    return burstRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BurstRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BurstRepository>(value),
    );
  }
}

String _$burstRepositoryHash() => r'139ed29fbaf4da1b6835d559f6987925707331f2';

@ProviderFor(burstFrameSource)
final burstFrameSourceProvider = BurstFrameSourceProvider._();

final class BurstFrameSourceProvider
    extends
        $FunctionalProvider<
          BurstFrameSource,
          BurstFrameSource,
          BurstFrameSource
        >
    with $Provider<BurstFrameSource> {
  BurstFrameSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'burstFrameSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$burstFrameSourceHash();

  @$internal
  @override
  $ProviderElement<BurstFrameSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BurstFrameSource create(Ref ref) {
    return burstFrameSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BurstFrameSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BurstFrameSource>(value),
    );
  }
}

String _$burstFrameSourceHash() => r'64f62dc046f1f9bfa934784c42469e589c4ccd88';

@ProviderFor(burstLoader)
final burstLoaderProvider = BurstLoaderProvider._();

final class BurstLoaderProvider
    extends $FunctionalProvider<BurstLoader, BurstLoader, BurstLoader>
    with $Provider<BurstLoader> {
  BurstLoaderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'burstLoaderProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$burstLoaderHash();

  @$internal
  @override
  $ProviderElement<BurstLoader> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BurstLoader create(Ref ref) {
    return burstLoader(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BurstLoader value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BurstLoader>(value),
    );
  }
}

String _$burstLoaderHash() => r'0ee1627d636906052a0d09afd1625144fc558a6a';
