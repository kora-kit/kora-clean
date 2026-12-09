// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_queue_list.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ReviewFilterChoice)
final reviewFilterChoiceProvider = ReviewFilterChoiceProvider._();

final class ReviewFilterChoiceProvider
    extends $NotifierProvider<ReviewFilterChoice, MediaFilter> {
  ReviewFilterChoiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reviewFilterChoiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reviewFilterChoiceHash();

  @$internal
  @override
  ReviewFilterChoice create() => ReviewFilterChoice();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MediaFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MediaFilter>(value),
    );
  }
}

String _$reviewFilterChoiceHash() =>
    r'6e4b34bdc1348eeac5f5f3b4cabefa6b172f4de1';

abstract class _$ReviewFilterChoice extends $Notifier<MediaFilter> {
  MediaFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<MediaFilter, MediaFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MediaFilter, MediaFilter>,
              MediaFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(reviewQueues)
final reviewQueuesProvider = ReviewQueuesProvider._();

final class ReviewQueuesProvider
    extends
        $FunctionalProvider<
          List<ReviewQueue>,
          List<ReviewQueue>,
          List<ReviewQueue>
        >
    with $Provider<List<ReviewQueue>> {
  ReviewQueuesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reviewQueuesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reviewQueuesHash();

  @$internal
  @override
  $ProviderElement<List<ReviewQueue>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  List<ReviewQueue> create(Ref ref) {
    return reviewQueues(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<ReviewQueue> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<ReviewQueue>>(value),
    );
  }
}

String _$reviewQueuesHash() => r'01a7bfb5f426c3b7b193a985e5c80895cbf46a0c';
