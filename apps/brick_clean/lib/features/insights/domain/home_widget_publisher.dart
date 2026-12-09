import 'package:brick_clean/features/insights/domain/insights.dart';

abstract interface class HomeWidgetPublisher {
  Future<void> publish(WidgetFigures? figures);
}
