import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/home/domain/engine_health.dart';
import 'package:brick_clean/features/home/domain/home_failure.dart';
import 'package:brick_clean/features/home/domain/home_repository.dart';
import 'package:brick_clean/src/rust/api/engine.dart' as rust;

class BridgeHomeRepository implements HomeRepository {
  const new(this._engine);

  final Future<rust.CleanEngine> Function() _engine;

  @override
  Future<Result<EngineHealth, HomeFailure>> checkEngine() async {
    try {
      final info = await (await _engine()).engineInfo();
      return Ok(
        EngineHealth(version: info.version, schemaVersion: info.schemaVersion),
      );
    } on rust.CleanFailure catch (failure) {
      return Err(_toFailure(failure.code));
    }
  }

  static HomeFailure _toFailure(String code) => switch (code) {
    'storage.wrong_key' || 'storage.invalid_key' => const HomeLocked(),
    'storage.database_newer' => const HomeNewerData(),
    _ => HomeUnexpected(code),
  };
}
