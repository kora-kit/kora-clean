import 'dart:async';
import 'dart:io';

import 'package:brick_clean/features/library_access/domain/library_access.dart';
import 'package:brick_clean/features/library_access/domain/library_item.dart';
import 'package:brick_clean/features/library_access/domain/photo_library_gateway.dart';
import 'package:photo_manager/photo_manager.dart';

class PhotoManagerGateway implements PhotoLibraryGateway {
  new();

  static const PermissionRequestOption _option = PermissionRequestOption();
  static const int _screenshotSubtype = 1 << 2;
  static const _livePhotoParts = 2;
  static const _screenshotsFolder = 'screenshots';

  StreamController<void>? _changes;

  @override
  Future<LibraryAccess> currentAccess() async =>
      _toAccess(await PhotoManager.getPermissionState(requestOption: _option));

  @override
  Future<LibraryAccess> requestAccess() async =>
      _toAccess(await PhotoManager.requestPermissionExtend());

  @override
  Future<void> changeSelection() async {
    if (Platform.isIOS) {
      await PhotoManager.presentLimited();
    } else {
      await PhotoManager.requestPermissionExtend();
    }
  }

  @override
  Future<void> openSettings() => PhotoManager.openSetting();

  @override
  Future<LibraryPage> readPage({required int index, required int size}) async {
    final entities = await PhotoManager.getAssetListPaged(
      page: index,
      pageCount: size,
    );
    final items = <LibraryItem>[];
    for (final entity in entities) {
      if (entity.isTrashed) continue;
      final item = await _toItem(entity);
      if (item != null) items.add(item);
    }
    return (items: items, last: entities.length < size);
  }

  @override
  Stream<void> get changes {
    final existing = _changes;
    if (existing != null) return existing.stream;
    final controller = StreamController<void>.broadcast(
      onListen: () {
        PhotoManager.addChangeCallback(_onChange);
        unawaited(PhotoManager.startChangeNotify());
      },
      onCancel: () {
        PhotoManager.removeChangeCallback(_onChange);
        unawaited(PhotoManager.stopChangeNotify());
      },
    );
    _changes = controller;
    return controller.stream;
  }

  void _onChange(Object? _) => _changes?.add(null);

  static LibraryAccess _toAccess(PermissionState state) => switch (state) {
    PermissionState.notDetermined => LibraryAccess.notAsked,
    PermissionState.restricted => LibraryAccess.restricted,
    PermissionState.denied => LibraryAccess.denied,
    PermissionState.limited => LibraryAccess.partial,
    PermissionState.authorized => LibraryAccess.full,
  };

  static Future<LibraryItem?> _toItem(AssetEntity entity) async {
    final kind = switch (entity.type) {
      AssetType.image => MediaKind.photo,
      AssetType.video => MediaKind.video,
      AssetType.audio || AssetType.other => null,
    };
    if (kind == null) return null;
    final seconds = entity.createDateSecond ?? entity.modifiedDateSecond ?? 0;
    final live = entity.isLivePhoto;
    return LibraryItem(
      platformId: entity.id,
      kind: kind,
      capturedAt: DateTime.fromMillisecondsSinceEpoch(
        seconds * Duration.millisecondsPerSecond,
        isUtc: true,
      ),
      pixelWidth: entity.width,
      pixelHeight: entity.height,
      onDevice: await entity.isLocallyAvailable(),
      compound: live ? CompoundKind.livePair : CompoundKind.single,
      partCount: live ? _livePhotoParts : 1,
      byteSize: live ? null : await _fileSize(entity),
      duration: kind == MediaKind.video
          ? Duration(seconds: entity.duration)
          : null,
      screenCapture: kind == MediaKind.photo && _isScreenCapture(entity),
      favourite: entity.isFavorite,
    );
  }

  static Future<int?> _fileSize(AssetEntity entity) async {
    try {
      final size = await entity.fileSize;
      return size > 0 ? size : null;
    } on Exception {
      return null;
    }
  }

  static bool _isScreenCapture(AssetEntity entity) {
    if (Platform.isIOS) {
      return entity.subtype & _screenshotSubtype == _screenshotSubtype;
    }
    final path = entity.relativePath;
    if (path == null) return false;
    return path
        .toLowerCase()
        .split('/')
        .any((segment) => segment == _screenshotsFolder);
  }
}
