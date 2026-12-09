import 'dart:async';

import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/easy_wins/data/memory_easy_wins_repository.dart';
import 'package:brick_clean/features/easy_wins/data/memory_media_reader.dart';
import 'package:brick_clean/features/easy_wins/domain/easy_wins_failure.dart';
import 'package:brick_clean/features/easy_wins/domain/identical_scanner.dart';
import 'package:brick_clean/features/easy_wins/domain/media_reader.dart';
import 'package:brick_clean/features/easy_wins/domain/scan.dart';
import 'package:flutter_test/flutter_test.dart';

const _hashA = HashWork(assetId: 'a', platformId: 'pa', partCount: 1);
const _hashB = HashWork(assetId: 'b', platformId: 'pb', partCount: 2);
const _compare = CompareWork(
  assetId: 'c',
  platformId: 'pc',
  referenceId: 'a',
  referencePlatformId: 'pa',
  partCount: 1,
);

MemoryMediaReader _reader() => MemoryMediaReader(
  files: {
    'pa': [List.generate(10, (i) => i)],
    'pb': [
      [1, 2, 3],
      [4, 5, 6, 7, 8],
    ],
    'pc': [List.generate(10, (i) => i)],
  },
);

List<int> _sent(MemoryEasyWinsRepository repository, String asset) => [
  for (final (id, input) in repository.submitted)
    if (id == asset)
      ...switch (input) {
        ChunkInput(:final chunk) || CompareInput(:final chunk) => chunk.bytes,
        UnreadableInput() || ChangedInput() => const <int>[],
      },
];

void main() {
  test(
    'every item is streamed whole, in order, ending on its last part',
    () async {
      final repository = MemoryEasyWinsRepository(work: [_hashA, _hashB]);
      final scanner = IdenticalScanner(repository, _reader());
      final result = await scanner.run((_) {});
      expect(result, isA<Ok<ScanProgress, EasyWinsFailure>>());
      expect(_sent(repository, 'a'), List.generate(10, (i) => i));
      expect(_sent(repository, 'b'), [1, 2, 3, 4, 5, 6, 7, 8]);
      final lastB = repository.submitted.lastWhere((s) => s.$1 == 'b').$2;
      expect(
        lastB,
        isA<ChunkInput>()
            .having((c) => c.chunk.last, 'last', isTrue)
            .having((c) => c.chunk.part, 'part', 1),
      );
    },
  );

  test(
    'a comparison sends each chunk with the matching reference bytes',
    () async {
      final repository = MemoryEasyWinsRepository(work: [_compare]);
      await IdenticalScanner(repository, _reader()).run((_) {});
      final inputs = repository.submitted.map((s) => s.$2).toList();
      expect(inputs, everyElement(isA<CompareInput>()));
      for (final input in inputs.cast<CompareInput>()) {
        expect(input.referenceBytes, input.chunk.bytes);
      }
    },
  );

  test('an unreadable item is reported and the scan still finishes', () async {
    final repository = MemoryEasyWinsRepository(work: [_hashA, _hashB]);
    final reader = _reader()..problems['pa'] = MediaReadProblem.unreadable;
    final result = await IdenticalScanner(repository, reader).run((_) {});
    expect(result, isA<Ok<ScanProgress, EasyWinsFailure>>());
    expect(repository.submitted.where((s) => s.$1 == 'a').map((s) => s.$2), [
      isA<UnreadableInput>(),
    ]);
    expect(repository.scanned, isTrue);
  });

  test('a file that changes while read is reported as changed', () async {
    final repository = MemoryEasyWinsRepository(work: [_hashA]);
    final reader = _reader()..problems['pa'] = MediaReadProblem.changed;
    await IdenticalScanner(repository, reader).run((_) {});
    expect(repository.submitted.single.$2, isA<ChangedInput>());
  });

  test('stopping a scan ends it as cancelled without finishing it', () async {
    final repository = MemoryEasyWinsRepository(work: [_hashA, _hashB]);
    final scanner = IdenticalScanner(repository, _reader());
    var stopped = false;
    final result = await scanner.run((progress) {
      if (!stopped && progress.finished == 1) {
        stopped = true;
        unawaited(scanner.cancel());
      }
    });
    expect(
      result,
      isA<Err<ScanProgress, EasyWinsFailure>>().having(
        (e) => e.failure,
        'failure',
        isA<ScanCancelled>(),
      ),
    );
    expect(repository.scanned, isFalse);
    expect(repository.cancelled, isTrue);
  });

  test('progress reaches the total when the scan finishes', () async {
    final repository = MemoryEasyWinsRepository(work: [_hashA, _hashB]);
    final seen = <ScanProgress>[];
    await IdenticalScanner(repository, _reader()).run(seen.add);
    expect(seen.last, const ScanProgress(finished: 2, total: 2));
  });
}
