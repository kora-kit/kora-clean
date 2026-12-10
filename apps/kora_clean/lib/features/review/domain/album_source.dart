import 'package:freezed_annotation/freezed_annotation.dart';

part 'album_source.freezed.dart';

@freezed
abstract class AlbumSummary with _$AlbumSummary {
  const factory({
    required String albumId,
    required String name,
    required int count,
  }) = _AlbumSummary;
}

abstract interface class AlbumSource {
  Future<List<AlbumSummary>> albums();

  Future<List<String>?> members(String albumId);
}
