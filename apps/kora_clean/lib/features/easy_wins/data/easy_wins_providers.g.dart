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

@ProviderFor(suggestionScanner)
final suggestionScannerProvider = SuggestionScannerProvider._();

final class SuggestionScannerProvider
    extends
        $FunctionalProvider<
          SuggestionScanner,
          SuggestionScanner,
          SuggestionScanner
        >
    with $Provider<SuggestionScanner> {
  SuggestionScannerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'suggestionScannerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$suggestionScannerHash();

  @$internal
  @override
  $ProviderElement<SuggestionScanner> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SuggestionScanner create(Ref ref) {
    return suggestionScanner(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SuggestionScanner value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SuggestionScanner>(value),
    );
  }
}

String _$suggestionScannerHash() => r'd80665ed57b442bb20e0b8173d06d6629099d4d8';
