// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(reviewRepository)
final reviewRepositoryProvider = ReviewRepositoryProvider._();

final class ReviewRepositoryProvider
    extends
        $FunctionalProvider<
          ReviewRepository,
          ReviewRepository,
          ReviewRepository
        >
    with $Provider<ReviewRepository> {
  ReviewRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reviewRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reviewRepositoryHash();

  @$internal
  @override
  $ProviderElement<ReviewRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ReviewRepository create(Ref ref) {
    return reviewRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReviewRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReviewRepository>(value),
    );
  }
}

String _$reviewRepositoryHash() => r'7c4cebfc8b86755ba7d61559f7f37ba029e25e6c';

@ProviderFor(mediaRemover)
final mediaRemoverProvider = MediaRemoverProvider._();

final class MediaRemoverProvider
    extends $FunctionalProvider<MediaRemover, MediaRemover, MediaRemover>
    with $Provider<MediaRemover> {
  MediaRemoverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mediaRemoverProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mediaRemoverHash();

  @$internal
  @override
  $ProviderElement<MediaRemover> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MediaRemover create(Ref ref) {
    return mediaRemover(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MediaRemover value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MediaRemover>(value),
    );
  }
}

String _$mediaRemoverHash() => r'5c7110df9984884d236d554ba9e120f98aac0f72';

@ProviderFor(thumbnailSource)
final thumbnailSourceProvider = ThumbnailSourceProvider._();

final class ThumbnailSourceProvider
    extends
        $FunctionalProvider<ThumbnailSource, ThumbnailSource, ThumbnailSource>
    with $Provider<ThumbnailSource> {
  ThumbnailSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'thumbnailSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$thumbnailSourceHash();

  @$internal
  @override
  $ProviderElement<ThumbnailSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ThumbnailSource create(Ref ref) {
    return thumbnailSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ThumbnailSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ThumbnailSource>(value),
    );
  }
}

String _$thumbnailSourceHash() => r'7934bcba48fda543fcaee7fcbd180684a06271ff';

@ProviderFor(trayCommitter)
final trayCommitterProvider = TrayCommitterProvider._();

final class TrayCommitterProvider
    extends $FunctionalProvider<TrayCommitter, TrayCommitter, TrayCommitter>
    with $Provider<TrayCommitter> {
  TrayCommitterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'trayCommitterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$trayCommitterHash();

  @$internal
  @override
  $ProviderElement<TrayCommitter> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TrayCommitter create(Ref ref) {
    return trayCommitter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TrayCommitter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TrayCommitter>(value),
    );
  }
}

String _$trayCommitterHash() => r'97c3f1070b0f9fd0df6f37db41d3652a514b099c';

@ProviderFor(thumbnail)
final thumbnailProvider = ThumbnailFamily._();

final class ThumbnailProvider
    extends
        $FunctionalProvider<
          AsyncValue<Uint8List?>,
          Uint8List?,
          FutureOr<Uint8List?>
        >
    with $FutureModifier<Uint8List?>, $FutureProvider<Uint8List?> {
  ThumbnailProvider._({
    required ThumbnailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'thumbnailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$thumbnailHash();

  @override
  String toString() {
    return r'thumbnailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Uint8List?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Uint8List?> create(Ref ref) {
    final argument = this.argument as String;
    return thumbnail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ThumbnailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$thumbnailHash() => r'846e144e24b8201067e4da2572aeb1db53da344a';

final class ThumbnailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Uint8List?>, String> {
  ThumbnailFamily._()
    : super(
        retry: null,
        name: r'thumbnailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ThumbnailProvider call(String platformId) =>
      ThumbnailProvider._(argument: platformId, from: this);

  @override
  String toString() => r'thumbnailProvider';
}
