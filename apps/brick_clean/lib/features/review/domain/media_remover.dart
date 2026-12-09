import 'dart:typed_data';

abstract interface class MediaRemover {
  int? get perRequestLimit;

  Future<bool> requestRemoval(List<String> platformIds);

  Future<Set<String>> goneOf(List<String> platformIds);
}

abstract interface class ThumbnailSource {
  Future<Uint8List?> thumbnail(String platformId);
}
