// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversion_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ConversionController)
final conversionControllerProvider = ConversionControllerFamily._();

final class ConversionControllerProvider
    extends $NotifierProvider<ConversionController, ConversionView> {
  ConversionControllerProvider._({
    required ConversionControllerFamily super.from,
    required ConversionTarget super.argument,
  }) : super(
         retry: null,
         name: r'conversionControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$conversionControllerHash();

  @override
  String toString() {
    return r'conversionControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ConversionController create() => ConversionController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConversionView value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConversionView>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ConversionControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$conversionControllerHash() =>
    r'5cea90c0dcc7ad2f656b15e1e5a9ee87d64a54d4';

final class ConversionControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ConversionController,
          ConversionView,
          ConversionView,
          ConversionView,
          ConversionTarget
        > {
  ConversionControllerFamily._()
    : super(
        retry: null,
        name: r'conversionControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ConversionControllerProvider call(ConversionTarget target) =>
      ConversionControllerProvider._(argument: target, from: this);

  @override
  String toString() => r'conversionControllerProvider';
}

abstract class _$ConversionController extends $Notifier<ConversionView> {
  late final _$args = ref.$arg as ConversionTarget;
  ConversionTarget get target => _$args;

  ConversionView build(ConversionTarget target);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ConversionView, ConversionView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ConversionView, ConversionView>,
              ConversionView,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
