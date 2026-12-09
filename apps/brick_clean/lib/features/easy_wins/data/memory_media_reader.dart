import 'dart:typed_data';

import 'package:brick_clean/features/easy_wins/domain/media_reader.dart';
import 'package:brick_clean/features/easy_wins/domain/scan.dart';

class MemoryMediaReader implements MediaReader {
  new({Map<String, List<List<int>>> files = const {}, this.chunkBytes = 4})
    : files = {...files};

  final Map<String, List<List<int>>> files;
  final Map<String, MediaReadProblem> problems = {};
  final int chunkBytes;
  final List<String> reads = [];
  final Map<String, PreviewPixels> previews = {};
  final List<(String, int)> previewReads = [];

  @override
  Future<PreviewPixels> preview(String platformId, {required int frame}) async {
    previewReads.add((platformId, frame));
    final pixels = previews[platformId];
    if (pixels == null) {
      throw const MediaReadException(MediaReadProblem.unreadable);
    }
    return pixels;
  }

  @override
  Stream<MediaChunk> read(String platformId, {required int partCount}) async* {
    reads.add(platformId);
    final problem = problems[platformId];
    if (problem != null) throw MediaReadException(problem);
    final parts = files[platformId];
    if (parts == null) {
      throw const MediaReadException(MediaReadProblem.unreadable);
    }
    for (var part = 0; part < parts.length; part++) {
      final data = parts[part];
      var offset = 0;
      do {
        final end = (offset + chunkBytes).clamp(0, data.length);
        yield MediaChunk(
          part: part,
          offset: offset,
          partSize: data.length,
          last: part == parts.length - 1 && end == data.length,
          bytes: Uint8List.fromList(data.sublist(offset, end)),
        );
        offset = end;
      } while (offset < data.length);
    }
  }
}
