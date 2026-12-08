sealed class LibraryFailure {
  const new();
}

final class LibraryLocked extends LibraryFailure {
  const new();
}

final class LibraryNewerData extends LibraryFailure {
  const new();
}

final class LibraryInvalidPage extends LibraryFailure {
  const new();
}

final class LibraryStaleGeneration extends LibraryFailure {
  const new();
}

final class LibraryUnexpected extends LibraryFailure {
  const new(this.code);

  final String code;
}
