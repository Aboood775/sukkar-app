import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'locale_provider.g.dart';

const supportedAppLocales = [Locale('ar'), Locale('en')];

/// Current app locale. Arabic (RTL) is the default.
@Riverpod(keepAlive: true)
class AppLocale extends _$AppLocale {
  @override
  Locale build() => const Locale('ar');

  void change(Locale locale) => state = locale;
}
