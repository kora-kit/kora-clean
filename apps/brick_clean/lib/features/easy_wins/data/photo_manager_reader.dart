import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:brick_clean/features/easy_wins/domain/media_reader.dart';
import 'package:brick_clean/features/easy_wins/domain/scan.dart';
import 'package:brick_clean_media/brick_clean_media.dart';
import 'package:photo_manager/photo_manager.dart';

class PhotoManagerReader implements MediaReader {
  const new();

  static const int _chunkBytes = 1 << 20;
  static const int _previewSide = 256;
  static const _media = BrickCleanMedia();
  static const _unreadable = MediaReadException(MediaReadProblem.unreadable);
  static const _changed = MediaReadException(MediaReadProblem.changed);

  @override
  Stream<MediaChunk> read(String platformId, {required int partCount}) async* {
    if (partCount != 1) throw _unreadable;
    final file = await _localFile(platformId);
    try {
      yield* _chunks(file);
    } on FileSystemException {
      throw _unreadable;
    } finally {
      await _discardCopy(file);
    }
  }

  @override
  Future<PreviewPixels> preview(String platformId, {required int frame}) async {
    try {
      final entity = await AssetEntity.fromId(platformId);
      if (entity == null || !await entity.isLocallyAvailable()) {
        throw _unreadable;
      }
      final bytes = entity.type == AssetType.video
          ? await _media.videoFrame(
              platformId,
              percent: frame,
              maxSide: _previewSide,
            )
          : await entity.thumbnailDataWithOption(
              const ThumbnailOption(size: ThumbnailSize.square(_previewSide)),
            );
      if (bytes == null) throw _unreadable;
      return await _decode(bytes);
    } on Exception catch (error) {
      if (error is MediaReadException) rethrow;
      throw _unreadable;
    }
  }

  static Future<PreviewPixels> _decode(Uint8List bytes) async {
    final buffer = await ui.ImmutableBuffer.fromUint8List(bytes);
    final descriptor = await ui.ImageDescriptor.encoded(buffer);
    final scale = max(descriptor.width, descriptor.height) / _previewSide;
    final codec = await descriptor.instantiateCodec(
      targetWidth: scale > 1 ? max(1, descriptor.width ~/ scale) : null,
      targetHeight: scale > 1 ? max(1, descriptor.height ~/ scale) : null,
    );
    final image = (await codec.getNextFrame()).image;
    try {
      final data = await image.toByteData();
      if (data == null) throw _unreadable;
      return PreviewPixels(
        width: image.width,
        height: image.height,
        rgba: data.buffer.asUint8List(),
      );
    } finally {
      image.dispose();
      codec.dispose();
      descriptor.dispose();
      buffer.dispose();
    }
  }

  static Future<File> _localFile(String platformId) async {
    try {
      final entity = await AssetEntity.fromId(platformId);
      if (entity == null || !await entity.isLocallyAvailable()) {
        throw _unreadable;
      }
      final file = await entity.originFile;
      if (file == null) throw _unreadable;
      return file;
    } on Exception catch (error) {
      if (error is MediaReadException) rethrow;
      throw _unreadable;
    }
  }

  static Stream<MediaChunk> _chunks(File file) async* {
    final before = file.statSync();
    final size = before.size;
    final handle = await file.open();
    try {
      var offset = 0;
      while (true) {
        final bytes = await handle.read(min(_chunkBytes, size - offset));
        if (bytes.isEmpty && offset < size) throw _changed;
        final end = offset + bytes.length;
        final last = end >= size;
        if (last) _unchanged(file, before);
        yield _chunk(offset, size, bytes, last: last);
        if (last) return;
        offset = end;
      }
    } finally {
      await handle.close();
    }
  }

  static MediaChunk _chunk(
    int offset,
    int size,
    Uint8List bytes, {
    required bool last,
  }) => MediaChunk(
    part: 0,
    offset: offset,
    partSize: size,
    last: last,
    bytes: bytes,
  );

  static void _unchanged(File file, FileStat before) {
    final after = file.statSync();
    if (after.size != before.size || after.modified != before.modified) {
      throw _changed;
    }
  }

  static Future<void> _discardCopy(File file) async {
    if (!Platform.isIOS) return;
    if (!file.path.startsWith(Directory.systemTemp.path)) return;
    try {
      await file.delete();
    } on FileSystemException {
      return;
    }
  }
}
