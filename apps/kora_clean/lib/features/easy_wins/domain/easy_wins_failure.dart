sealed class EasyWinsFailure {
  const new();
}

final class EasyWinsLocked extends EasyWinsFailure {
  const new();
}

final class EasyWinsNewerData extends EasyWinsFailure {
  const new();
}

final class ScanNotRun extends EasyWinsFailure {
  const new();
}

final class ScanAlreadyRunning extends EasyWinsFailure {
  const new();
}

final class ScanCancelled extends EasyWinsFailure {
  const new();
}

final class GroupGone extends EasyWinsFailure {
  const new();
}

final class GroupNeedsKeeper extends EasyWinsFailure {
  const new();
}

final class GroupItemLocked extends EasyWinsFailure {
  const new();
}

final class EasyWinsUnexpected extends EasyWinsFailure {
  const new(this.code);

  final String code;
}
