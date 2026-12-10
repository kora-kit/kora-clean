import 'dart:io';

import 'package:flutter/services.dart';
import 'package:kora_clean/features/insights/domain/home_widget_publisher.dart';
import 'package:kora_clean/features/insights/domain/insights.dart';

class ChannelHomeWidgetPublisher implements HomeWidgetPublisher {
  const new();

  static const _channel = MethodChannel('app.korakit.clean/home_widget');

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
