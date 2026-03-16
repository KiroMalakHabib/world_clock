import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:world_clock/core/extensions/context_extensions.dart';
import 'package:world_clock/core/providers/clock_format_provider.dart';
import 'package:world_clock/core/providers/locale_provider.dart';
import 'package:world_clock/core/providers/theme_provider.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  static const _localeNames = {
    'en': 'English',
    'ar': '\u0627\u0644\u0639\u0631\u0628\u064a\u0629',
    'es': 'Espa\u00f1ol',
    'fr': 'Fran\u00e7ais',
    'it': 'Italiano',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);
    final use24h = ref.watch(clockFormatProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.settingsTitle),
      ),
      body: ListView(
        children: [
          // Theme
          ListTile(
            leading: const Icon(Icons.palette_outlined),
            title: Text(context.l10n.themeTitle),
            subtitle: Text(
              switch (themeMode) {
                ThemeMode.light => context.l10n.themeLight,
                ThemeMode.dark => context.l10n.themeDark,
                ThemeMode.system => context.l10n.themeSystem,
              },
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.only(
              start: 56,
              end: 16,
            ),
            child: SegmentedButton<ThemeMode>(
              segments: [
                ButtonSegment(
                  value: ThemeMode.light,
                  label: Text(context.l10n.themeLight),
                  icon: const Icon(Icons.light_mode, size: 18),
                ),
                ButtonSegment(
                  value: ThemeMode.dark,
                  label: Text(context.l10n.themeDark),
                  icon: const Icon(Icons.dark_mode, size: 18),
                ),
                ButtonSegment(
                  value: ThemeMode.system,
                  label: Text(context.l10n.themeSystem),
                  icon: const Icon(
                    Icons.settings_suggest,
                    size: 18,
                  ),
                ),
              ],
              selected: {themeMode},
              onSelectionChanged: (selected) {
                unawaited(
                  ref
                      .read(themeModeProvider.notifier)
                      .setThemeMode(selected.first),
                );
              },
            ),
          ),
          const Divider(height: 32),
          // Language
          ListTile(
            leading: const Icon(Icons.language_outlined),
            title: Text(context.l10n.languageTitle),
          ),
          ...LocaleNotifier.supportedLocales.map((loc) {
            final isSelected =
                locale?.languageCode == loc.languageCode;
            return ListTile(
              contentPadding:
                  const EdgeInsetsDirectional.only(start: 56),
              leading: Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: isSelected
                    ? context.colorScheme.primary
                    : null,
              ),
              title: Text(
                _localeNames[loc.languageCode] ??
                    loc.languageCode,
              ),
              onTap: () {
                unawaited(
                  ref
                      .read(localeProvider.notifier)
                      .setLocale(Locale(loc.languageCode)),
                );
              },
            );
          }),
          const Divider(height: 32),
          // Time format
          SwitchListTile(
            secondary: const Icon(Icons.access_time),
            title: Text(context.l10n.timeFormatTitle),
            subtitle: Text(
              use24h
                  ? context.l10n.format24h
                  : context.l10n.format12h,
            ),
            value: use24h,
            onChanged: (_) => unawaited(
                  ref.read(clockFormatProvider.notifier).toggle(),
                ),
          ),
          const Divider(height: 32),
          // About
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(context.l10n.about),
            subtitle: Text(context.l10n.version('1.0.0')),
          ),
        ],
      ),
    );
  }
}
