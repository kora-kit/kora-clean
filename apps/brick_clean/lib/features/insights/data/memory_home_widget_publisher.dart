import 'package:brick_clean/features/insights/domain/home_widget_publisher.dart';
import 'package:brick_clean/features/insights/domain/insights.dart';

class MemoryHomeWidgetPublisher implements HomeWidgetPublisher {
  final List<WidgetFigures?> published = [];

  @override
  Future<void> publish(WidgetFigures? figures) async => published.add(figures);
}
