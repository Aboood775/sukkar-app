import 'package:material_ui/material_ui.dart';

/// Design tokens: the Wakel token system with El Abd's own palette, taken
/// from elabdfoods.com — pink #E5AAB9 / #D9829B, cocoa #683A2A, dark
/// chocolate #24140F, orange #F0853F, peach/blush backgrounds.
/// Names follow the reference CSS (`--bg`, `--s1`, `--tx`, `--b`, ...).
///
/// - [brand]: cocoa in light, pink in dark — active nav, prices, badges.
/// - [accent1]/[accent2]: the pink fill of primary buttons; text on it is
///   [onAccent] (dark cocoa), like the buttons on the brand's site.
/// - [warm]: orange, used for offers.
@immutable
class AppTokens extends ThemeExtension<AppTokens> {
  const AppTokens({
    required this.bg,
    required this.bg2,
    required this.s1,
    required this.s2,
    required this.s3,
    required this.bd,
    required this.bd2,
    required this.tx,
    required this.t2,
    required this.t3,
    required this.t4,
    required this.brand,
    required this.brand2,
    required this.brandSoft,
    required this.onBrand,
    required this.accent1,
    required this.accent2,
    required this.onAccent,
    required this.ok,
    required this.okSoft,
    required this.warm,
    required this.warmSoft,
    required this.warmGrad1,
    required this.warmGrad2,
    required this.error,
    required this.card,
    required this.cardShadow,
    required this.pop,
    required this.mono,
    required this.glow1,
    required this.glow2,
    required this.nav,
  });

  final Color bg, bg2, s1, s2, s3, bd, bd2;
  final Color tx, t2, t3, t4;
  final Color brand, brand2, brandSoft, onBrand;
  final Color accent1, accent2, onAccent;
  final Color ok, okSoft, warm, warmSoft, warmGrad1, warmGrad2, error;
  final Color card, pop, mono, glow1, glow2, nav;
  final List<BoxShadow> cardShadow;

  static const light = AppTokens(
    bg: Color(0xFFFCF4F0),
    bg2: Color(0xFFFFFFFF),
    s1: Color(0x0824140F),
    s2: Color(0x0D24140F),
    s3: Color(0x1424140F),
    bd: Color(0x1A683A2A),
    bd2: Color(0x2E683A2A),
    tx: Color(0xFF24140F),
    t2: Color(0xA824140F),
    t3: Color(0x7324140F),
    t4: Color(0x3824140F),
    brand: Color(0xFF683A2A),
    brand2: Color(0xFF8B5743),
    brandSoft: Color(0x17683A2A),
    onBrand: Color(0xFFFFFFFF),
    accent1: Color(0xFFEDBBC8),
    accent2: Color(0xFFD9829B),
    onAccent: Color(0xFF4A2418),
    ok: Color(0xFF16A34A),
    okSoft: Color(0x1A16A34A),
    warm: Color(0xFFD96A20),
    warmSoft: Color(0x24F08542),
    warmGrad1: Color(0xFFF59A5B),
    warmGrad2: Color(0xFFE0742B),
    error: Color(0xFFE5484D),
    card: Color(0xDBFFFFFF),
    cardShadow: [
      BoxShadow(color: Color(0x14683A2A), spreadRadius: 1),
      BoxShadow(color: Color(0x52683A2A), blurRadius: 50, offset: Offset(0, 24), spreadRadius: -30),
    ],
    pop: Color(0xFFFFFFFF),
    mono: Color(0xFFFDF6F2),
    glow1: Color(0x99E5AAB9),
    glow2: Color(0xBFFDDCC4),
    nav: Color(0xD1FFFFFF),
  );

  static const dark = AppTokens(
    bg: Color(0xFF110A08),
    bg2: Color(0xFF180F0C),
    s1: Color(0x09FFFFFF),
    s2: Color(0x11FFFFFF),
    s3: Color(0x1AFFFFFF),
    bd: Color(0x14FFF0EB),
    bd2: Color(0x24FFF0EB),
    tx: Color(0xFFFBF1EC),
    t2: Color(0xA8FBF1EC),
    t3: Color(0x6BFBF1EC),
    t4: Color(0x38FBF1EC),
    brand: Color(0xFFE5AAB9),
    brand2: Color(0xFFF2C6D1),
    brandSoft: Color(0x29E5AAB9),
    onBrand: Color(0xFF2A140F),
    accent1: Color(0xFFF0C1CD),
    accent2: Color(0xFFDE8FA6),
    onAccent: Color(0xFF2A140F),
    ok: Color(0xFF3DDC84),
    okSoft: Color(0x243DDC84),
    warm: Color(0xFFF59A5B),
    warmSoft: Color(0x26F59A5B),
    warmGrad1: Color(0xFFF7A86E),
    warmGrad2: Color(0xFFE9772F),
    error: Color(0xFFFF5F5A),
    card: Color(0x0DFFF5F0),
    cardShadow: [
      BoxShadow(color: Color(0x12FFF0EB), spreadRadius: 1),
      BoxShadow(color: Color(0xE6000000), blurRadius: 80, offset: Offset(0, 40), spreadRadius: -40),
    ],
    pop: Color(0xFF1C120F),
    mono: Color(0x59000000),
    glow1: Color(0x73A0505F),
    glow2: Color(0x59824628),
    nav: Color(0xD9241814),
  );

  @override
  AppTokens copyWith() => this;

  @override
  AppTokens lerp(ThemeExtension<AppTokens>? other, double t) {
    if (other is! AppTokens) return this;
    Color c(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppTokens(
      bg: c(bg, other.bg),
      bg2: c(bg2, other.bg2),
      s1: c(s1, other.s1),
      s2: c(s2, other.s2),
      s3: c(s3, other.s3),
      bd: c(bd, other.bd),
      bd2: c(bd2, other.bd2),
      tx: c(tx, other.tx),
      t2: c(t2, other.t2),
      t3: c(t3, other.t3),
      t4: c(t4, other.t4),
      brand: c(brand, other.brand),
      brand2: c(brand2, other.brand2),
      brandSoft: c(brandSoft, other.brandSoft),
      onBrand: c(onBrand, other.onBrand),
      accent1: c(accent1, other.accent1),
      accent2: c(accent2, other.accent2),
      onAccent: c(onAccent, other.onAccent),
      ok: c(ok, other.ok),
      okSoft: c(okSoft, other.okSoft),
      warm: c(warm, other.warm),
      warmSoft: c(warmSoft, other.warmSoft),
      warmGrad1: c(warmGrad1, other.warmGrad1),
      warmGrad2: c(warmGrad2, other.warmGrad2),
      error: c(error, other.error),
      card: c(card, other.card),
      cardShadow: BoxShadow.lerpList(cardShadow, other.cardShadow, t)!,
      pop: c(pop, other.pop),
      mono: c(mono, other.mono),
      glow1: c(glow1, other.glow1),
      glow2: c(glow2, other.glow2),
      nav: c(nav, other.nav),
    );
  }
}

extension AppTokensX on BuildContext {
  AppTokens get tokens => Theme.of(this).extension<AppTokens>()!;
}
