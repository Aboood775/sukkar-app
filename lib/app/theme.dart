import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'theme/app_tokens.dart';

export 'theme/app_tokens.dart';

abstract final class AppTheme {
  static ThemeData light() => _build(AppTokens.light, Brightness.light);

  static ThemeData dark() => _build(AppTokens.dark, Brightness.dark);

  static ThemeData _build(AppTokens t, Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: t.brand,
      brightness: brightness,
      primary: t.brand,
      onPrimary: t.onBrand,
      secondary: t.warm,
      error: t.error,
      surface: t.bg,
      onSurface: t.tx,
      onSurfaceVariant: t.t2,
      outline: t.bd2,
      outlineVariant: t.bd,
      surfaceContainerLowest: t.pop,
    );

    final base = ThemeData(colorScheme: scheme, useMaterial3: true, brightness: brightness);
    // IBM Plex Sans Arabic stands in for Wakel's Graphik Arabic (same neutral
    // grotesk feel, free on Google Fonts). Tight tracking like the reference.
    final text = GoogleFonts.ibmPlexSansArabicTextTheme(base.textTheme)
        .apply(bodyColor: t.tx, displayColor: t.tx)
        .copyWith(
          displaySmall: GoogleFonts.ibmPlexSansArabic(
              fontSize: 32, fontWeight: FontWeight.w500, letterSpacing: -1.28, height: 1.15, color: t.tx),
          headlineSmall: GoogleFonts.ibmPlexSansArabic(
              fontSize: 26, fontWeight: FontWeight.w600, letterSpacing: -.9, height: 1.25, color: t.tx),
          titleMedium: GoogleFonts.ibmPlexSansArabic(fontSize: 16, fontWeight: FontWeight.w600, color: t.tx),
          bodyLarge: GoogleFonts.ibmPlexSansArabic(fontSize: 16, fontWeight: FontWeight.w500, height: 1.5, color: t.tx),
          bodyMedium: GoogleFonts.ibmPlexSansArabic(fontSize: 14.5, height: 1.6, color: t.tx),
          bodySmall: GoogleFonts.ibmPlexSansArabic(fontSize: 12.5, color: t.t3),
        );

    return base.copyWith(
      extensions: [t],
      textTheme: text,
      scaffoldBackgroundColor: t.bg,
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        foregroundColor: t.tx,
        titleTextStyle: text.titleLarge?.copyWith(fontWeight: FontWeight.w600),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: t.tx,
        contentTextStyle: text.bodyMedium?.copyWith(color: t.bg),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: t.brand),
      // Soft fade-forward between screens on Android (iOS keeps its native slide).
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
        },
      ),
    );
  }
}
