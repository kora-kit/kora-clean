import 'dart:io';

import 'package:brick_clean/features/review/domain/media_remover.dart';
import 'package:flutter/services.dart';
import 'package:photo_manager/photo_manager.dart';

class PhotoManagerRemover implements MediaRemover {
  const new();

  @override
  int? get perRequestLimit => null;

  @override
  Future<bool> requestRemoval(List<String> platformIds) async {
    try {
      if (Platform.isAndroid) {
        final entities = <AssetEntity>[];
        for (final id in platformIds) {
          final entity = await AssetEntity.fromId(id);
          if (entity != null) entities.add(entity);
        }
        await PhotoManager.editor.android.moveToTrash(entities);
      } else {
        await PhotoManager.editor.deleteWithIds(platformIds);
      }
      return true;
    } on PlatformException {
      return false;
    }
  }

  @override
  Future<Set<String>> goneOf(List<String> platformIds) async {
    final gone = <String>{};
    for (final id in platformIds) {
      final entity = await AssetEntity.fromId(id);
      if (entity == null || entity.isTrashed) gone.add(id);
    }
    return gone;
  }
}

class PhotoManagerThumbnails implements ThumbnailSource {
  const new();

  static const _edge = 512;

  @override
  Future<Uint8List?> thumbnail(String platformId) async {
    final entity = await AssetEntity.fromId(platformId);
    return await entity?.thumbnailDataWithSize(
      const ThumbnailSize.square(_edge),
    );
  }
}
