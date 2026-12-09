// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_widget_lifecycle.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(homeWidgetLifecycle)
final homeWidgetLifecycleProvider = HomeWidgetLifecycleProvider._();

final class HomeWidgetLifecycleProvider
    extends
        $FunctionalProvider<
          AppLifecycleListener,
          AppLifecycleListener,
          AppLifecycleListener
        >
    with $Provider<AppLifecycleListener> {
  HomeWidgetLifecycleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeWidgetLifecycleProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeWidgetLifecycleHash();

  @$internal
  @override
  $ProviderElement<AppLifecycleListener> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AppLifecycleListener create(Ref ref) {
    return homeWidgetLifecycle(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppLifecycleListener value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppLifecycleListener>(value),
    );
  }
}

String _$homeWidgetLifecycleHash() =>
    r'f46c843f050e84974e09210b665eda8b67c14b47';
