import 'package:brick_clean/features/easy_wins/domain/scan.dart';

enum MediaReadProblem { unreadable, changed }

class MediaReadException implements Exception {
  const new(this.problem);

  final MediaReadProblem problem;
}

abstract interface class MediaReader {
  Stream<MediaChunk> read(String platformId, {required int partCount});

  Future<PreviewPixels> preview(String platformId, {required int frame});
}
