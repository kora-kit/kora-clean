import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/convert/data/memory_conversion_repository.dart';
import 'package:brick_clean/features/convert/data/memory_media_converter.dart';
import 'package:brick_clean/features/convert/domain/conversion.dart';
import 'package:brick_clean/features/convert/domain/conversion_failure.dart';
import 'package:brick_clean/features/convert/domain/conversion_runner.dart';
import 'package:flutter_test/flutter_test.dart';

Future<(MemoryConversionRepository, Result<int, ConversionFailure>)> _run(
  MemoryMediaConverter converter,
) async {
  final repository = MemoryConversionRepository();
  final runner = ConversionRunner(repository, converter);
  final planned = await runner.plan(
    sessionId: 's',
    assetId: 'a',
    kind: ConversionKind.videoCompression,
  );
  final plan = (planned as Ok<ConversionPlan, ConversionFailure>).value;
  return (repository, await runner.run(plan, 'p'));
}

void main() {
  test('a new item the library does not hold is recorded as failed and '
      'nothing joins the tray', () async {
    final (repository, result) = await _run(
      MemoryMediaConverter(
        outcome: const ConverterWritten(platformId: 'new', byteSize: 10),
      ),
    );
    expect(repository.trayCount, 0);
    expect(repository.recorded.values.single, isA<ConverterRefused>());
    expect(
      (result as Err<int, ConversionFailure>).failure,
      isA<ConversionRefused>().having(
        (f) => f.reason,
        'reason',
        ConversionRefusal.newItemNotFound,
      ),
    );
  });

  test('a confirmed new item is recorded with the size the library reports '
      'and the original joins the tray', () async {
    final (repository, result) = await _run(
      MemoryMediaConverter(
        outcome: const ConverterWritten(platformId: 'new', byteSize: 10),
        library: const {'new': 1234},
      ),
    );
    expect(result, isA<Ok<int, ConversionFailure>>());
    expect(repository.trayCount, 1);
    final recorded = repository.recorded.values.single as ConverterWritten;
    expect(recorded.byteSize, 1234);
  });

  test('stopping a running conversion records a cancellation and changes '
      'no decision', () async {
    final converter = MemoryMediaConverter();
    final repository = MemoryConversionRepository();
    final runner = ConversionRunner(repository, converter);
    final planned = await runner.plan(
      sessionId: 's',
      assetId: 'a',
      kind: ConversionKind.videoCompression,
    );
    final running = runner.run(
      (planned as Ok<ConversionPlan, ConversionFailure>).value,
      'p',
    );
    await Future<void>.delayed(Duration.zero);
    await runner.cancel();
    final result = await running;
    expect(repository.trayCount, 0);
    expect(
      (result as Err<int, ConversionFailure>).failure,
      isA<ConversionRefused>().having(
        (f) => f.reason,
        'reason',
        ConversionRefusal.cancelled,
      ),
    );
  });
}
