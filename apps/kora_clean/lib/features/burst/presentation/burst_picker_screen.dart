import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kora_clean/app/result.dart';
import 'package:kora_clean/features/burst/domain/burst.dart';
import 'package:kora_clean/features/burst/presentation/burst_controller.dart';
import 'package:kora_clean/features/burst/presentation/burst_frame_tile.dart';
import 'package:kora_clean/features/burst/presentation/burst_text.dart';
import 'package:kora_clean/l10n/app_localizations.dart';
import 'package:kora_ui/kora_ui.dart';
import 'package:material_ui/material_ui.dart';

class BurstPickerScreen extends ConsumerWidget {
  const new({required this.target, super.key});

  final BurstTarget target;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(burstControllerProvider(target));
    ref.listen(burstControllerProvider(target), (_, next) {
      if (next case AsyncData(value: Ok(value: BurstView(saved: true)))) {
        context.pop(true);
      }
    });
    return KoraScaffold(
      title: l10n.burstTitle,
      body: KoraAsyncView<BurstView>(
        state: switch (state) {
          AsyncData(value: Ok(:final value)) => KoraLoaded(value),
          AsyncData(value: Err(:final failure)) => KoraLoadFailed(failure),
          AsyncError(:final error) => KoraLoadFailed(error),
          AsyncLoading() => const KoraLoading(),
        },
        isEmpty: (value) => value.data.frames.isEmpty,
        data: (_, value) => _Picker(target: target, view: value),
        empty: (_) => KoraEmptyState(
          icon: Icons.burst_mode_outlined,
          title: l10n.burstNoFrames,
        ),
        error: (_, error) => KoraEmptyState(
          icon: Icons.error_outline,
          title: l10n.burstFailure(error),
        ),
      ),
    );
  }
}

class _Picker extends ConsumerWidget {
  const new({required this.target, required this.view});

  final BurstTarget target;
  final BurstView view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(burstControllerProvider(target).notifier);
    final notice = view.notice;
    final frames = view.data.frames;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        KoraListItem(icon: Icons.info_outline, title: l10n.burstExplain),
        if (notice != null)
          KoraStatusBanner(
            message: l10n.burstFailure(notice),
            tone: KoraTone.warning,
            icon: Icons.info_outline,
          ),
        Expanded(
          child: KoraTileGrid<BurstChoice>(
            items: frames,
            keyOf: (frame) => frame.item.assetId,
            labelOf: (frame) => l10n.burstFrameLabel(
              frames.indexOf(frame) + 1,
              view.remove.contains(frame.item.assetId)
                  ? l10n.burstRemove
                  : l10n.burstKeep,
            ),
            selecting: true,
            selected: {
              for (final frame in frames)
                if (!view.remove.contains(frame.item.assetId))
                  frame.item.assetId,
            },
            onToggle: (frame) => controller.toggle(frame.item.assetId),
            tileBuilder: (context, frame) => BurstFrameTile(
              frame: frame,
              remove: view.remove.contains(frame.item.assetId),
              bestShot: view.data.bestShot == frame.item.assetId,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.all(context.kora.spacing.md),
          child: KoraButton(
            label: l10n.burstAccept(view.remove.length),
            onPressed: view.busy ? null : controller.accept,
          ),
        ),
      ],
    );
  }
}
