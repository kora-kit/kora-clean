import 'dart:async';
import 'dart:typed_data';

import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/easy_wins/data/memory_easy_wins_repository.dart';
import 'package:brick_clean/features/easy_wins/data/memory_media_reader.dart';
import 'package:brick_clean/features/easy_wins/domain/easy_wins_failure.dart';
import 'package:brick_clean/features/easy_wins/domain/media_reader.dart';
import 'package:brick_clean/features/easy_wins/domain/scan.dart';
import 'package:brick_clean/features/easy_wins/domain/suggestion_scanner.dart';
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
        PreviewInput() || UnreadableInput() || ChangedInput() => const <int>[],
      },
];

void main() {
  test(
    'every item is streamed whole, in order, ending on its last part',
    () async {
      final repository = MemoryEasyWinsRepository(work: [_hashA, _hashB]);
      final scanner = SuggestionScanner(repository, _reader());
      final result = await scanner.run({SuggestionKind.identical}, (_) {});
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
      await SuggestionScanner(
        repository,
        _reader(),
      ).run({SuggestionKind.identical}, (_) {});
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
    final result = await SuggestionScanner(
      repository,
      reader,
    ).run({SuggestionKind.identical}, (_) {});
    expect(result, isA<Ok<ScanProgress, EasyWinsFailure>>());
    expect(repository.submitted.where((s) => s.$1 == 'a').map((s) => s.$2), [
      isA<UnreadableInput>(),
    ]);
    expect(repository.scannedKinds, contains(SuggestionKind.identical));
  });

  test('a file that changes while read is reported as changed', () async {
    final repository = MemoryEasyWinsRepository(work: [_hashA]);
    final reader = _reader()..problems['pa'] = MediaReadProblem.changed;
    await SuggestionScanner(
      repository,
      reader,
    ).run({SuggestionKind.identical}, (_) {});
    expect(repository.submitted.single.$2, isA<ChangedInput>());
  });

  test('stopping a scan ends it as cancelled without finishing it', () async {
    final repository = MemoryEasyWinsRepository(work: [_hashA, _hashB]);
    final scanner = SuggestionScanner(repository, _reader());
    var stopped = false;
    final result = await scanner.run({SuggestionKind.identical}, (progress) {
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
    expect(repository.scannedKinds, isEmpty);
    expect(repository.cancelled, isTrue);
  });

  test('progress reaches the total when the scan finishes', () async {
    final repository = MemoryEasyWinsRepository(work: [_hashA, _hashB]);
    final seen = <ScanProgress>[];
    await SuggestionScanner(
      repository,
      _reader(),
    ).run({SuggestionKind.identical}, seen.add);
    expect(seen.last, const ScanProgress(finished: 2, total: 2));
  });

  test('a photo sends one preview and a video sends one per frame', () async {
    final repository = MemoryEasyWinsRepository(
      work: const [
        PreviewWork(assetId: 'p', platformId: 'pp', frames: []),
        PreviewWork(assetId: 'v', platformId: 'pv', frames: [10, 50, 90]),
      ],
    );
    final pixels = PreviewPixels(width: 1, height: 1, rgba: Uint8List(4));
    final reader = _reader()..previews.addAll({'pp': pixels, 'pv': pixels});
    await SuggestionScanner(
      repository,
      reader,
    ).run({SuggestionKind.lookAlike}, (_) {});
    expect(reader.previewReads, [
      ('pp', 0),
      ('pv', 10),
      ('pv', 50),
      ('pv', 90),
    ]);
    expect(repository.scans, [
      {SuggestionKind.lookAlike},
    ]);
  });

  test('a preview the reader cannot give is sent as unreadable', () async {
    final repository = MemoryEasyWinsRepository(
      work: const [
        PreviewWork(assetId: 'p', platformId: 'missing', frames: []),
      ],
    );
    await SuggestionScanner(
      repository,
      _reader(),
    ).run({SuggestionKind.softShots}, (_) {});
    expect(repository.submitted.single.$2, isA<UnreadableInput>());
  });
}
