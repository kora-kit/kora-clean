enum BurstRefusal { unreadable, notABurst, decidedRemove, unavailable, inBatch }

sealed class BurstFailure {
  const new();
}

final class BurstRefused extends BurstFailure {
  const new(this.reason);

  final BurstRefusal reason;
}

final class BurstUnexpected extends BurstFailure {
  const new(this.code);

  final String code;
}
