import 'dart:async';

import 'package:brick_clean/app/result.dart';
import 'package:brick_clean/features/easy_wins/domain/easy_wins_failure.dart';
import 'package:brick_clean/features/easy_wins/domain/easy_wins_repository.dart';
import 'package:brick_clean/features/easy_wins/domain/media_reader.dart';
import 'package:brick_clean/features/easy_wins/domain/scan.dart';

class SuggestionScanner {
  new(this._repository, this._reader, {this.batchSize = 8});

  final EasyWinsRepository _repository;
  final MediaReader _reader;
  final int batchSize;
  String? _scanId;

  Future<Result<ScanProgress, EasyWinsFailure>> run(
    Set<SuggestionKind> kinds,
    void Function(ScanProgress progress) onProgress,
  ) async {
    final started = await _repository.startScan(kinds);
    final String scanId;
    switch (started) {
      case Err(:final failure):
        return Err(failure);
      case Ok(:final value):
        scanId = value.scanId;
        _scanId = scanId;
        onProgress(value.progress);
    }
    try {
      while (true) {
        final next = await _repository.next(scanId, batchSize);
        final ScanBatch batch;
        switch (next) {
          case Err(:final failure):
            return Err(failure);
          case Ok(:final value):
            batch = value;
        }
        onProgress(batch.progress);
        if (batch.finished) return Ok(batch.progress);
        for (final work in batch.work) {
          final failure = await _process(scanId, work, onProgress);
          if (failure != null) return Err(failure);
        }
      }
    } finally {
      if (_scanId == scanId) _scanId = null;
    }
  }

  Future<void> cancel() async {
    final scanId = _scanId;
    if (scanId == null) return;
    _scanId = null;
    await _repository.cancel(scanId);
  }

  Future<EasyWinsFailure?> _process(
    String scanId,
    ScanWork work,
    void Function(ScanProgress progress) onProgress,
  ) async {
    await for (final input in _inputs(work)) {
      final submitted = await _repository.submit(scanId, work.assetId, input);
      switch (submitted) {
        case Err(:final failure):
          return failure;
        case Ok(:final value):
          onProgress(value);
      }
    }
    return null;
  }

  Stream<ScanInput> _inputs(ScanWork work) async* {
    try {
      final inputs = switch (work) {
        HashWork(:final platformId, :final partCount) =>
          _reader
              .read(platformId, partCount: partCount)
              .map<ScanInput>(ChunkInput.new),
        CompareWork(
          :final platformId,
          :final referencePlatformId,
          :final partCount,
        ) =>
          _compare(platformId, referencePlatformId, partCount),
        PreviewWork(:final platformId, :final frames) => _previews(
          platformId,
          frames,
        ),
      };
      await for (final input in inputs) {
        yield input;
      }
    } on MediaReadException catch (error) {
      yield switch (error.problem) {
        MediaReadProblem.unreadable => const UnreadableInput(),
        MediaReadProblem.changed => const ChangedInput(),
      };
    }
  }

  Stream<ScanInput> _previews(String platformId, List<int> frames) async* {
    for (final frame in frames.isEmpty ? const [0] : frames) {
      yield PreviewInput(
        frame,
        await _reader.preview(platformId, frame: frame),
      );
    }
  }

  Stream<ScanInput> _compare(
    String platformId,
    String referencePlatformId,
    int partCount,
  ) async* {
    final own = StreamIterator(_reader.read(platformId, partCount: partCount));
    final reference = StreamIterator(
      _reader.read(referencePlatformId, partCount: partCount),
    );
    try {
      while (await own.moveNext()) {
        if (!await reference.moveNext() ||
            reference.current.bytes.length != own.current.bytes.length) {
          yield const ChangedInput();
          return;
        }
        yield CompareInput(own.current, reference.current.bytes);
      }
    } finally {
      await own.cancel();
      await reference.cancel();
    }
  }
}
