import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:world_clock/core/l10n/app_localizations.dart';
import 'package:world_clock/core/providers/locale_provider.dart';
import 'package:world_clock/core/providers/theme_provider.dart';
import 'package:world_clock/core/router/app_router.dart';
import 'package:world_clock/core/theme/app_theme.dart';

class WorldClockApp extends ConsumerWidget {
  const WorldClockApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);

    return MaterialApp.router(
      title: 'World Clock',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      locale: locale,
      localizationsDelegates:
          AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: appRouter,
    );
  }
}
