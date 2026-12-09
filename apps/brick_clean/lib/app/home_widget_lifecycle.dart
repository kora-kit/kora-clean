import 'package:brick_clean/features/insights/data/insights_providers.dart';
import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_widget_lifecycle.g.dart';

@Riverpod(keepAlive: true)
AppLifecycleListener homeWidgetLifecycle(Ref ref) {
  final listener = AppLifecycleListener(
    onHide: () => ref.read(homeWidgetSyncProvider).refresh(),
  );
  ref.onDispose(listener.dispose);
  return listener;
}
