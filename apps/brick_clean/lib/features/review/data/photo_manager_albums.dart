import 'package:brick_clean/features/review/domain/album_source.dart';
import 'package:photo_manager/photo_manager.dart';

class PhotoManagerAlbums implements AlbumSource {
  const new();

  static const _maxMembers = 500000;

  @override
  Future<List<AlbumSummary>> albums() async {
    final paths = await PhotoManager.getAssetPathList();
    return [
      for (final path in paths)
        AlbumSummary(
          albumId: path.id,
          name: path.name,
          count: await path.assetCountAsync,
        ),
    ];
  }

  @override
  Future<List<String>?> members(String albumId) async {
    final paths = await PhotoManager.getAssetPathList();
    final path = paths.where((p) => p.id == albumId).firstOrNull;
    if (path == null) return null;
    final count = await path.assetCountAsync;
    final assets = await path.getAssetListRange(
      start: 0,
      end: count < _maxMembers ? count : _maxMembers,
    );
    return [for (final asset in assets) asset.id];
  }
}
