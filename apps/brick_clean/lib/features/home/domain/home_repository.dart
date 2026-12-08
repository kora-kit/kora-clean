import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/home/domain/engine_health.dart';
import 'package:brick_clean/features/home/domain/home_failure.dart';

abstract interface class HomeRepository {
  Future<Result<EngineHealth, HomeFailure>> checkEngine();
}
