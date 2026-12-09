sealed class InsightsFailure {
  const new();
}

final class InsightsLocked extends InsightsFailure {
  const new();
}

final class InsightsNewerData extends InsightsFailure {
  const new();
}

final class ExportNotWritable extends InsightsFailure {
  const new();
}

final class InsightsUnexpected extends InsightsFailure {
  const new(this.code);

  final String code;
}
