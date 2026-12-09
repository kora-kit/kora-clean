import 'package:brick_ui/brick_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'unlock_providers.g.dart';

@Riverpod(keepAlive: true)
LifetimeUnlockStore unlockStore(Ref ref) {
  final store = MemoryLifetimeUnlockStore(unlocked: kDebugMode, catalog: null);
  ref.onDispose(store.dispose);
  return store;
}

typedef UnlockAttempt = ({bool busy, LifetimeUnlockFailure? failure});

@riverpod
class UnlockAction extends _$UnlockAction {
  @override
  UnlockAttempt build() => (busy: false, failure: null);

  Future<void> buy() =>
      _attempt(() => ref.read(unlockStoreProvider).purchase());

  Future<void> restore() =>
      _attempt(() => ref.read(unlockStoreProvider).restore());

  Future<void> _attempt(Future<LifetimeUnlockState> Function() call) async {
    if (state.busy) return;
    state = (busy: true, failure: null);
    final outcome = await call();
    state = (
      busy: false,
      failure: outcome is LifetimeUnlockFailed ? outcome.reason : null,
    );
  }
}
