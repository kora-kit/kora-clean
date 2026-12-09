// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'convert_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(conversionRepository)
final conversionRepositoryProvider = ConversionRepositoryProvider._();

final class ConversionRepositoryProvider
    extends
        $FunctionalProvider<
          ConversionRepository,
          ConversionRepository,
          ConversionRepository
        >
    with $Provider<ConversionRepository> {
  ConversionRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'conversionRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$conversionRepositoryHash();

  @$internal
  @override
  $ProviderElement<ConversionRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ConversionRepository create(Ref ref) {
    return conversionRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConversionRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConversionRepository>(value),
    );
  }
}

String _$conversionRepositoryHash() =>
    r'edd5eea8a19646086342a6016264d4be23414be1';

@ProviderFor(mediaConverter)
final mediaConverterProvider = MediaConverterProvider._();

final class MediaConverterProvider
    extends $FunctionalProvider<MediaConverter, MediaConverter, MediaConverter>
    with $Provider<MediaConverter> {
  MediaConverterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mediaConverterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mediaConverterHash();

  @$internal
  @override
  $ProviderElement<MediaConverter> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MediaConverter create(Ref ref) {
    return mediaConverter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MediaConverter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MediaConverter>(value),
    );
  }
}

String _$mediaConverterHash() => r'1a1d32335387a36810ecf44c260c100dde9e449b';

@ProviderFor(conversionRunner)
final conversionRunnerProvider = ConversionRunnerProvider._();

final class ConversionRunnerProvider
    extends
        $FunctionalProvider<
          ConversionRunner,
          ConversionRunner,
          ConversionRunner
        >
    with $Provider<ConversionRunner> {
  ConversionRunnerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'conversionRunnerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$conversionRunnerHash();

  @$internal
  @override
  $ProviderElement<ConversionRunner> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ConversionRunner create(Ref ref) {
    return conversionRunner(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConversionRunner value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConversionRunner>(value),
    );
  }
}

String _$conversionRunnerHash() => r'7c1684ba7583ea2acc624250bd130ca0122df92f';

@ProviderFor(mediaTools)
final mediaToolsProvider = MediaToolsProvider._();

final class MediaToolsProvider
    extends $FunctionalProvider<MediaTools, MediaTools, MediaTools>
    with $Provider<MediaTools> {
  MediaToolsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mediaToolsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mediaToolsHash();

  @$internal
  @override
  $ProviderElement<MediaTools> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MediaTools create(Ref ref) {
    return mediaTools(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MediaTools value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MediaTools>(value),
    );
  }
}

String _$mediaToolsHash() => r'a63287d63036d573691ea0be549e6ea5e46b431d';
