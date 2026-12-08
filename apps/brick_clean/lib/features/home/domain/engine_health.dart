import 'package:freezed_annotation/freezed_annotation.dart';

part 'engine_health.freezed.dart';

@freezed
abstract class EngineHealth with _$EngineHealth {
  const factory({required String version, required int schemaVersion}) =
      _EngineHealth;
}
