import 'dart:io';

import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/home/data/bridge_home_repository.dart';
import 'package:brick_clean/features/home/domain/engine_health.dart';
import 'package:brick_clean/features/home/domain/home_failure.dart';
import 'package:brick_clean/src/rust/api/engine.dart' show CleanEngine;
import 'package:brick_clean/src/rust/frb_generated.dart';
import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart';
import 'package:flutter_test/flutter_test.dart';

String _libraryPath() {
  final name = Platform.isMacOS
      ? 'libbrick_clean_domain.dylib'
      : Platform.isWindows
      ? 'brick_clean_domain.dll'
      : 'libbrick_clean_domain.so';
  return '../../target/debug/$name';
}

void main() {
  late Directory directory;

  setUpAll(() async {
    await RustLib.init(externalLibrary: ExternalLibrary.open(_libraryPath()));
  });

  setUp(() => directory = Directory.systemTemp.createTempSync('brick_clean'));

  tearDown(() => directory.deleteSync(recursive: true));

  BridgeHomeRepository repository(int keyByte) => BridgeHomeRepository(
    () => CleanEngine.open(
      databasePath: '${directory.path}/clean.db',
      key: List.filled(32, keyByte),
    ),
  );

  test('the encrypted store opens again with the same key', () async {
    final first = await repository(1).checkEngine();
    final second = await repository(1).checkEngine();
    expect(first, isA<Ok<EngineHealth, HomeFailure>>());
    expect(
      (second as Ok<EngineHealth, HomeFailure>).value,
      (first as Ok<EngineHealth, HomeFailure>).value,
    );
  });

  test('a wrong key arrives as a typed failure, never an exception', () async {
    await repository(1).checkEngine();
    final wrongKey = await repository(2).checkEngine();
    expect(
      (wrongKey as Err<EngineHealth, HomeFailure>).failure,
      isA<HomeLocked>(),
    );
  });
}
