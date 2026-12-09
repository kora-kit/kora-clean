import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/insights/domain/home_widget_publisher.dart';
import 'package:brick_clean/features/insights/domain/insights_repository.dart';

class HomeWidgetSync {
  const new(
    this._repository,
    this._publisher, {
    required this.now,
    required this.seesLibrary,
  });

  final InsightsRepository _repository;
  final HomeWidgetPublisher _publisher;
  final DateTime Function() now;
  final Future<bool> Function() seesLibrary;

  Future<void> refresh() async {
    if (!await seesLibrary()) {
      await _publisher.publish(null);
      return;
    }
    final figures = await _repository.widgetFigures(now());
    await _publisher.publish(switch (figures) {
      Ok(:final value) => value,
      Err() => null,
    });
  }
}
