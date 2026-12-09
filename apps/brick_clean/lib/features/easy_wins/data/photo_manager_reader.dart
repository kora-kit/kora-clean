import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:brick_clean/features/easy_wins/domain/media_reader.dart';
import 'package:brick_clean/features/easy_wins/domain/scan.dart';
import 'package:photo_manager/photo_manager.dart';

class PhotoManagerReader implements MediaReader {
  const new();

  static const int _chunkBytes = 1 << 20;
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
