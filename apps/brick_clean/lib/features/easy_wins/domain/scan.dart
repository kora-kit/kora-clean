import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'scan.freezed.dart';

@freezed
abstract class ScanProgress with _$ScanProgress {
  const factory({required int finished, required int total}) = _ScanProgress;
}

sealed class ScanWork {
  const new({required this.assetId, required this.platformId});

  final String assetId;
  final String platformId;
}

final class HashWork extends ScanWork {
  const new({
    required super.assetId,
    required super.platformId,
    required this.partCount,
  });

  final int partCount;
}

final class CompareWork extends ScanWork {
  const new({
    required super.assetId,
    required super.platformId,
    required this.referenceId,
    required this.referencePlatformId,
    required this.partCount,
  });

  final String referenceId;
  final String referencePlatformId;
  final int partCount;
}

@freezed
abstract class ScanBatch with _$ScanBatch {
  const factory({
    required List<ScanWork> work,
    required bool finished,
    required ScanProgress progress,
  }) = _ScanBatch;
}

class MediaChunk {
  const new({
    required this.part,
    required this.offset,
    required this.partSize,
    required this.last,
    required this.bytes,
  });

  final int part;
  final int offset;
  final int partSize;
  final bool last;
  final Uint8List bytes;
}

sealed class ScanInput {
  const new();
}

final class ChunkInput extends ScanInput {
  const new(this.chunk);

  final MediaChunk chunk;
}

final class CompareInput extends ScanInput {
  const new(this.chunk, this.referenceBytes);

  final MediaChunk chunk;
  final Uint8List referenceBytes;
}

final class UnreadableInput extends ScanInput {
  const new();
}

final class ChangedInput extends ScanInput {
  const new();
}
