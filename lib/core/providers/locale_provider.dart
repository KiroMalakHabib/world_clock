import 'dart:ui';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:world_clock/core/providers/shared_preferences_provider.dart';

part 'locale_provider.g.dart';

const _localeKey = 'locale';

@Riverpod(keepAlive: true)
class LocaleNotifier extends _$LocaleNotifier {
  static const supportedLocales = [
    Locale('en'),
    Locale('ar'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
  ];

  @override
  Locale? build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final code = prefs.getString(_localeKey);
    if (code == null) return null;
    return Locale(code);
  }

  Future<void> setLocale(Locale? locale) async {
    final prefs = ref.read(sharedPreferencesProvider);
    if (locale == null) {
      await prefs.remove(_localeKey);
    } else {
      await prefs.setString(_localeKey, locale.languageCode);
    }
    state = locale;
  }
}
