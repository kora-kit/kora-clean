import 'dart:typed_data';

import 'package:brick_clean/features/review/domain/media_remover.dart';

class MemoryMediaRemover implements MediaRemover, ThumbnailSource {
  new({Iterable<String> library = const [], this.perRequestLimit})
    : library = {...library};

  final Set<String> library;
  final List<List<String>> requests = [];
  bool accept = true;
  bool fail = false;

  @override
  final int? perRequestLimit;

  @override
  Future<bool> requestRemoval(List<String> platformIds) async {
    requests.add(platformIds);
    if (fail) return false;
    if (accept) library.removeAll(platformIds);
    return true;
  }

  @override
  Future<Set<String>> goneOf(List<String> platformIds) async =>
      platformIds.where((id) => !library.contains(id)).toSet();

  @override
  Future<Uint8List?> thumbnail(String platformId) async => null;
}
