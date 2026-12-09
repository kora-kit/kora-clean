// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'easy_wins_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(easyWinsRepository)
final easyWinsRepositoryProvider = EasyWinsRepositoryProvider._();

final class EasyWinsRepositoryProvider
    extends
        $FunctionalProvider<
          EasyWinsRepository,
          EasyWinsRepository,
          EasyWinsRepository
        >
    with $Provider<EasyWinsRepository> {
  EasyWinsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'easyWinsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$easyWinsRepositoryHash();

  @$internal
  @override
  $ProviderElement<EasyWinsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  EasyWinsRepository create(Ref ref) {
    return easyWinsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EasyWinsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EasyWinsRepository>(value),
    );
  }
}

String _$easyWinsRepositoryHash() =>
    r'c20f6361c158d42b8505f4b71a1abf0aff38fb52';

@ProviderFor(mediaReader)
final mediaReaderProvider = MediaReaderProvider._();

final class MediaReaderProvider
    extends $FunctionalProvider<MediaReader, MediaReader, MediaReader>
    with $Provider<MediaReader> {
  MediaReaderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mediaReaderProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mediaReaderHash();

  @$internal
  @override
  $ProviderElement<MediaReader> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MediaReader create(Ref ref) {
    return mediaReader(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MediaReader value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MediaReader>(value),
    );
  }
}

String _$mediaReaderHash() => r'b58fe22bd753616f15ad31b980fef942ef1d8b70';

@ProviderFor(identicalScanner)
final identicalScannerProvider = IdenticalScannerProvider._();

final class IdenticalScannerProvider
    extends
        $FunctionalProvider<
          IdenticalScanner,
          IdenticalScanner,
          IdenticalScanner
        >
    with $Provider<IdenticalScanner> {
  IdenticalScannerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'identicalScannerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$identicalScannerHash();

  @$internal
  @override
  $ProviderElement<IdenticalScanner> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  IdenticalScanner create(Ref ref) {
    return identicalScanner(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IdenticalScanner value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IdenticalScanner>(value),
    );
  }
}

String _$identicalScannerHash() => r'4cdd88a7c46c1bb1b4c08e939a099b6f6c0a2cbd';
