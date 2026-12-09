import 'package:brick_clean/features/review/domain/album_source.dart';

class MemoryAlbumSource implements AlbumSource {
  new({Map<String, (String, List<String>)> albums = const {}})
    : _albums = {...albums};

  final Map<String, (String, List<String>)> _albums;

  void remove(String albumId) => _albums.remove(albumId);

  @override
  Future<List<AlbumSummary>> albums() async => [
    for (final MapEntry(key: id, value: (name, members)) in _albums.entries)
      AlbumSummary(albumId: id, name: name, count: members.length),
  ];

  @override
  Future<List<String>?> members(String albumId) async => _albums[albumId]?.$2;
}
