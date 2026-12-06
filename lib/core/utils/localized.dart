import 'package:material_ui/material_ui.dart';

extension LocalizedText on BuildContext {
  bool get isArabic => Localizations.localeOf(this).languageCode == 'ar';

  /// Picks the Arabic or English variant of a bilingual database field.
  String pick(String ar, String en) => isArabic ? ar : en;

  /// Same as [pick] for optional fields; falls back to the other language.
  String? pickOrNull(String? ar, String? en) => isArabic ? (ar ?? en) : (en ?? ar);
}
