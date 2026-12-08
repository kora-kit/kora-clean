import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/home/data/home_providers.dart';
import 'package:brick_clean/features/home/domain/engine_health.dart';
import 'package:brick_clean/features/home/domain/home_failure.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_controller.g.dart';

@riverpod
class HomeController extends _$HomeController {
  @override
  Future<Result<EngineHealth, HomeFailure>> build() {
    return ref.watch(homeRepositoryProvider).checkEngine();
  }

  Future<void> reload() async {
    ref.invalidateSelf();
    await future;
  }
}
