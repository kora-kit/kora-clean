import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/home/domain/engine_health.dart';
import 'package:brick_clean/features/home/domain/home_failure.dart';
import 'package:brick_clean/features/home/domain/home_repository.dart';

class MemoryHomeRepository implements HomeRepository {
  new({this.failure});

  HomeFailure? failure;

  @override
  Future<Result<EngineHealth, HomeFailure>> checkEngine() async {
    final failure = this.failure;
    if (failure != null) return Err(failure);
    return const Ok(EngineHealth(version: 'memory', schemaVersion: 1));
  }
}
