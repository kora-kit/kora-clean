// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'insights_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(insightsRepository)
final insightsRepositoryProvider = InsightsRepositoryProvider._();

final class InsightsRepositoryProvider
    extends
        $FunctionalProvider<
          InsightsRepository,
          InsightsRepository,
          InsightsRepository
        >
    with $Provider<InsightsRepository> {
  InsightsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'insightsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$insightsRepositoryHash();

  @$internal
  @override
  $ProviderElement<InsightsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InsightsRepository create(Ref ref) {
    return insightsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InsightsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InsightsRepository>(value),
    );
  }
}

String _$insightsRepositoryHash() =>
    r'd3b9da42daaebb3b4b0db01891f82404ccb2ff13';

@ProviderFor(exportSaver)
final exportSaverProvider = ExportSaverProvider._();

final class ExportSaverProvider
    extends $FunctionalProvider<ExportSaver, ExportSaver, ExportSaver>
    with $Provider<ExportSaver> {
  ExportSaverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'exportSaverProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$exportSaverHash();

  @$internal
  @override
  $ProviderElement<ExportSaver> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ExportSaver create(Ref ref) {
    return exportSaver(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExportSaver value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ExportSaver>(value),
    );
  }
}

String _$exportSaverHash() => r'5177fd821c61b4dd5105992cbcc62d4e446bcbf8';

@ProviderFor(homeWidgetPublisher)
final homeWidgetPublisherProvider = HomeWidgetPublisherProvider._();

final class HomeWidgetPublisherProvider
    extends
        $FunctionalProvider<
          HomeWidgetPublisher,
          HomeWidgetPublisher,
          HomeWidgetPublisher
        >
    with $Provider<HomeWidgetPublisher> {
  HomeWidgetPublisherProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeWidgetPublisherProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeWidgetPublisherHash();

  @$internal
  @override
  $ProviderElement<HomeWidgetPublisher> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  HomeWidgetPublisher create(Ref ref) {
    return homeWidgetPublisher(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HomeWidgetPublisher value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HomeWidgetPublisher>(value),
    );
  }
}

String _$homeWidgetPublisherHash() =>
    r'03659f6901368f70b77725372b5706f795a94853';

@ProviderFor(dataExporter)
final dataExporterProvider = DataExporterProvider._();

final class DataExporterProvider
    extends $FunctionalProvider<DataExporter, DataExporter, DataExporter>
    with $Provider<DataExporter> {
  DataExporterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dataExporterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dataExporterHash();

  @$internal
  @override
  $ProviderElement<DataExporter> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DataExporter create(Ref ref) {
    return dataExporter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DataExporter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DataExporter>(value),
    );
  }
}

String _$dataExporterHash() => r'27052c3e7aa09ac64f252f6567efcd6dcc4d44bb';

@ProviderFor(homeWidgetSync)
final homeWidgetSyncProvider = HomeWidgetSyncProvider._();

final class HomeWidgetSyncProvider
    extends $FunctionalProvider<HomeWidgetSync, HomeWidgetSync, HomeWidgetSync>
    with $Provider<HomeWidgetSync> {
  HomeWidgetSyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeWidgetSyncProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeWidgetSyncHash();

  @$internal
  @override
  $ProviderElement<HomeWidgetSync> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  HomeWidgetSync create(Ref ref) {
    return homeWidgetSync(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HomeWidgetSync value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HomeWidgetSync>(value),
    );
  }
}

String _$homeWidgetSyncHash() => r'0a4e34b09af1347d28bda76264c2e71e80811d1b';
