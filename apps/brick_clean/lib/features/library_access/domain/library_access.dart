enum LibraryAccess {
  notAsked,
  denied,
  restricted,
  partial,
  full;

  bool get seesLibrary => this == partial || this == full;
}
