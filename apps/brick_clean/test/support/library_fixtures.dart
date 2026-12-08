import 'package:brick_clean/features/library_access/domain/library_item.dart';

LibraryItem photoItem(int i) => LibraryItem(
  platformId: 'photo-$i',
  kind: MediaKind.photo,
  capturedAt: DateTime.utc(2026).add(Duration(minutes: i)),
  pixelWidth: 4000,
  pixelHeight: 3000,
  onDevice: true,
  byteSize: 2000000,
);

LibraryItem videoItem(int i) => LibraryItem(
  platformId: 'video-$i',
  kind: MediaKind.video,
  capturedAt: DateTime.utc(2026, 2).add(Duration(minutes: i)),
  pixelWidth: 1920,
  pixelHeight: 1080,
  onDevice: true,
  duration: const Duration(seconds: 30),
);

List<LibraryItem> mixedLibrary({int photos = 3, int videos = 1}) => [
  for (var i = 0; i < photos; i++) photoItem(i),
  for (var i = 0; i < videos; i++) videoItem(i),
];
