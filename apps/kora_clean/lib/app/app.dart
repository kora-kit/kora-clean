import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kora_clean/app/home_widget_lifecycle.dart';
import 'package:kora_clean/app/router.dart';
import 'package:kora_clean/l10n/app_localizations.dart';
import 'package:kora_ui/kora_ui.dart';
import 'package:material_ui/material_ui.dart';

class KoraCleanApp extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(homeWidgetLifecycleProvider);
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: KoraTheme.light(accent: KoraAccent.lagoon),
      darkTheme: KoraTheme.dark(accent: KoraAccent.lagoon),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
