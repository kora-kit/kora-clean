import 'dart:io';

import 'package:brick_clean/features/insights/domain/home_widget_publisher.dart';
import 'package:brick_clean/features/insights/domain/insights.dart';
import 'package:flutter/services.dart';

class ChannelHomeWidgetPublisher implements HomeWidgetPublisher {
  const new();

  static const _channel = MethodChannel('dev.brick.brick_clean/home_widget');

  @override
  Future<void> publish(WidgetFigures? figures) async {
    if (!Platform.isAndroid) return;
    try {
      await _channel.invokeMethod<void>(
        'publish',
        figures == null
            ? null
            : {
                'year': figures.year,
                'month': figures.month,
                'left': figures.left,
                'reviewed': figures.reviewed,
                'streak': figures.currentStreak,
              },
      );
    } on PlatformException {
      return;
    } on MissingPluginException {
      return;
    }
  }
}
