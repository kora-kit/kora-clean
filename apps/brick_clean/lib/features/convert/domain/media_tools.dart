import 'package:brick_clean/features/library_access/domain/library_item.dart';
import 'package:brick_clean/features/review/domain/review_item.dart';

enum ItemTool { compressVideo, pairedStill, burstPicker }

class MediaTools {
  const new({
    required this.compressVideo,
    required this.pairedStill,
    required this.burstPicker,
  });

  final bool compressVideo;
  final bool pairedStill;
  final bool burstPicker;

  List<ItemTool> forItem(ReviewItem item) => [
    if (compressVideo &&
        item.onDevice &&
        item.kind == MediaKind.video &&
        item.compound == CompoundKind.single)
      ItemTool.compressVideo,
    if (pairedStill && item.onDevice && item.compound == CompoundKind.livePair)
      ItemTool.pairedStill,
    if (burstPicker && item.compound == CompoundKind.burst)
      ItemTool.burstPicker,
  ];
}
