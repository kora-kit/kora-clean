// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(libraryRepository)
final libraryRepositoryProvider = LibraryRepositoryProvider._();

final class LibraryRepositoryProvider
    extends
        $FunctionalProvider<
          LibraryRepository,
          LibraryRepository,
          LibraryRepository
        >
    with $Provider<LibraryRepository> {
  LibraryRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'libraryRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$libraryRepositoryHash();

  @$internal
  @override
  $ProviderElement<LibraryRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LibraryRepository create(Ref ref) {
    return libraryRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LibraryRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LibraryRepository>(value),
    );
  }
}

String _$libraryRepositoryHash() => r'a6e836b1c564ab92281e7d7c3d899fb91cd6d5db';

@ProviderFor(photoLibraryGateway)
final photoLibraryGatewayProvider = PhotoLibraryGatewayProvider._();

final class PhotoLibraryGatewayProvider
    extends
        $FunctionalProvider<
          PhotoLibraryGateway,
          PhotoLibraryGateway,
          PhotoLibraryGateway
        >
    with $Provider<PhotoLibraryGateway> {
  PhotoLibraryGatewayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'photoLibraryGatewayProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$photoLibraryGatewayHash();

  @$internal
  @override
  $ProviderElement<PhotoLibraryGateway> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PhotoLibraryGateway create(Ref ref) {
    return photoLibraryGateway(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PhotoLibraryGateway value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PhotoLibraryGateway>(value),
    );
  }
}

String _$photoLibraryGatewayHash() =>
    r'8f37ed56aba5b3f717235e8f05f88c128bb74bce';

@ProviderFor(librarySyncer)
final librarySyncerProvider = LibrarySyncerProvider._();

final class LibrarySyncerProvider
    extends $FunctionalProvider<LibrarySyncer, LibrarySyncer, LibrarySyncer>
    with $Provider<LibrarySyncer> {
  LibrarySyncerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'librarySyncerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$librarySyncerHash();

  @$internal
  @override
  $ProviderElement<LibrarySyncer> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LibrarySyncer create(Ref ref) {
    return librarySyncer(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LibrarySyncer value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LibrarySyncer>(value),
    );
  }
}

String _$librarySyncerHash() => r'659f62b8f6a5f78adf2155ca46608c8d0dab177f';
