sealed class ReviewFailure {
  const new();
}

final class ReviewLocked extends ReviewFailure {
  const new();
}

final class ReviewNewerData extends ReviewFailure {
  const new();
}

final class ReviewEmptyQueue extends ReviewFailure {
  const new();
}

final class ReviewSessionGone extends ReviewFailure {
  const new();
}

final class ReviewItemLocked extends ReviewFailure {
  const new();
}

final class ReviewItemUnavailable extends ReviewFailure {
  const new();
}

final class ReviewNothingToUndo extends ReviewFailure {
  const new();
}

final class ReviewEmptyTray extends ReviewFailure {
  const new();
}

final class ReviewBatchPending extends ReviewFailure {
  const new();
}

final class ReviewAlbumGone extends ReviewFailure {
  const new();
}

final class ReviewTooManyItems extends ReviewFailure {
  const new();
}

final class ReviewItemsLocked extends ReviewFailure {
  const new(this.count);

  final int count;
}

final class ReviewUnexpected extends ReviewFailure {
  const new(this.code);

  final String code;
}
