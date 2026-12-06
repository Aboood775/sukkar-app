import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Warm patisserie palette: burgundy + cream + gold.
abstract final class AppColors {
  static const burgundy = Color(0xFF7A1F2B);
  static const burgundyDark = Color(0xFF4E1019);
  static const cream = Color(0xFFFFF8EE);
  static const creamDeep = Color(0xFFF3E6D3);
  static const creamCard = Color(0xFFFBF0E1);
  static const gold = Color(0xFFC9A227);
  static const goldLight = Color(0xFFF2E2B0);
}

abstract final class AppTheme {
  static ThemeData light() => _build(
        ColorScheme.fromSeed(
          seedColor: AppColors.burgundy,
          primary: AppColors.burgundy,
          secondary: AppColors.gold,
          secondaryContainer: AppColors.goldLight,
          onSecondaryContainer: AppColors.burgundyDark,
          surface: AppColors.cream,
          surfaceContainer: AppColors.creamDeep,
          surfaceContainerLow: AppColors.creamCard,
        ),
      );

  static ThemeData dark() => _build(
        ColorScheme.fromSeed(
          seedColor: AppColors.burgundy,
          brightness: Brightness.dark,
          secondary: AppColors.gold,
        ),
      );

  static ThemeData _build(ColorScheme scheme) {
    final base = ThemeData(colorScheme: scheme, useMaterial3: true);
    return base.copyWith(
      textTheme: GoogleFonts.cairoTextTheme(base.textTheme),
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        titleTextStyle: GoogleFonts.cairo(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: scheme.onSurface,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        clipBehavior: Clip.antiAlias,
        color: scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surfaceContainer,
        indicatorColor: scheme.secondaryContainer,
        labelTextStyle: WidgetStatePropertyAll(
          GoogleFonts.cairo(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
    );
  }
}
