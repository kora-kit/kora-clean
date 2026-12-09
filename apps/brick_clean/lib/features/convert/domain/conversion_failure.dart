enum ConversionRefusal {
  notOnDevice,
  littleToGain,
  wrongKind,
  unknownSize,
  notEnoughSpace,
  newItemNotFound,
  notSmaller,
  itemUnavailable,
  itemInBatch,
  cancelled,
  failed,
}

sealed class ConversionFailure {
  const new();
}

final class ConversionRefused extends ConversionFailure {
  const new(this.reason);

  final ConversionRefusal reason;
}

final class ConversionUnexpected extends ConversionFailure {
  const new(this.code);

  final String code;
}
