// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LibraryController)
final libraryControllerProvider = LibraryControllerProvider._();

final class LibraryControllerProvider
    extends
        $AsyncNotifierProvider<
          LibraryController,
          Result<LibraryView, LibraryFailure>
        > {
  LibraryControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'libraryControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$libraryControllerHash();

  @$internal
  @override
  LibraryController create() => LibraryController();
}

String _$libraryControllerHash() => r'b1abe16f01ac0abd20624229a282b75bc9c14827';

abstract class _$LibraryController
    extends $AsyncNotifier<Result<LibraryView, LibraryFailure>> {
  FutureOr<Result<LibraryView, LibraryFailure>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<Result<LibraryView, LibraryFailure>>,
              Result<LibraryView, LibraryFailure>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Result<LibraryView, LibraryFailure>>,
                Result<LibraryView, LibraryFailure>
              >,
              AsyncValue<Result<LibraryView, LibraryFailure>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
