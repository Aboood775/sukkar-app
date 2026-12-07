import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../core/storage/preferences.dart';

part 'locale_provider.g.dart';

const supportedAppLocales = [Locale('ar'), Locale('en')];

const _localeKey = 'app_locale';
const _themeKey = 'theme_mode';

/// Current app locale, persisted. Arabic (RTL) is the default.
@Riverpod(keepAlive: true)
class AppLocale extends _$AppLocale {
  @override
  Locale build() {
    final code = ref.watch(sharedPreferencesProvider).getString(_localeKey);
    return code == 'en' ? const Locale('en') : const Locale('ar');
  }

  void change(Locale locale) {
    state = locale;
    ref.read(sharedPreferencesProvider).setString(_localeKey, locale.languageCode);
  }
}

/// Light / dark / follow the phone, persisted. Follows the phone by default.
@Riverpod(keepAlive: true)
class AppThemeMode extends _$AppThemeMode {
  @override
  ThemeMode build() {
    final name = ref.watch(sharedPreferencesProvider).getString(_themeKey);
    return ThemeMode.values.firstWhere((m) => m.name == name, orElse: () => ThemeMode.system);
  }

  void change(ThemeMode mode) {
    state = mode;
    ref.read(sharedPreferencesProvider).setString(_themeKey, mode.name);
  }
}
