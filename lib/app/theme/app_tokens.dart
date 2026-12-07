import 'package:material_ui/material_ui.dart';

/// Design tokens, mirroring the Wakel design system with the El Abd palette:
/// Wakel blue → burgundy, Wakel orange → caramel gold.
/// Names follow the reference CSS (`--bg`, `--s1`, `--tx`, `--b`, ...).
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
  final Color brand, brand2, brandSoft;
  final Color ok, okSoft, warm, warmSoft, warmGrad1, warmGrad2, error;
  final Color card, pop, mono, glow1, glow2, nav;
  final List<BoxShadow> cardShadow;

  static const light = AppTokens(
    bg: Color(0xFFF4EEE7),
    bg2: Color(0xFFFAF6F1),
    s1: Color(0x083C1419),
    s2: Color(0x0D3C1419),
    s3: Color(0x143C1419),
    bd: Color(0x143C1419),
    bd2: Color(0x243C1419),
    tx: Color(0xFF1B1012),
    t2: Color(0x9E1B1012),
    t3: Color(0x6B1B1012),
    t4: Color(0x381B1012),
    brand: Color(0xFF8E1F32),
    brand2: Color(0xFFB23A4E),
    brandSoft: Color(0x178E1F32),
    ok: Color(0xFF16A34A),
    okSoft: Color(0x1A16A34A),
    warm: Color(0xFFC77A12),
    warmSoft: Color(0x1CC77A12),
    warmGrad1: Color(0xFFF0A93B),
    warmGrad2: Color(0xFFD9851A),
    error: Color(0xFFE5484D),
    card: Color(0xCCFFFFFF),
    cardShadow: [
      BoxShadow(color: Color(0x123C1419), spreadRadius: 1),
      BoxShadow(color: Color(0x4D6E281E), blurRadius: 50, offset: Offset(0, 24), spreadRadius: -30),
    ],
    pop: Color(0xFFFFFFFF),
    mono: Color(0xFFF7F2EC),
    glow1: Color(0x8CE9B7BF),
    glow2: Color(0x73F0C88C),
    nav: Color(0xC7FFFFFF),
  );

  static const dark = AppTokens(
    bg: Color(0xFF080506),
    bg2: Color(0xFF0E0A0B),
    s1: Color(0x09FFFFFF),
    s2: Color(0x11FFFFFF),
    s3: Color(0x1AFFFFFF),
    bd: Color(0x13FFFFFF),
    bd2: Color(0x21FFFFFF),
    tx: Color(0xFFFBF4F1),
    t2: Color(0xA3FAEEEA),
    t3: Color(0x66FAEEEA),
    t4: Color(0x38FAEEEA),
    brand: Color(0xFFC9364E),
    brand2: Color(0xFFE0607A),
    brandSoft: Color(0x2EC9364E),
    ok: Color(0xFF3DDC84),
    okSoft: Color(0x243DDC84),
    warm: Color(0xFFFFB24D),
    warmSoft: Color(0x24FFB24D),
    warmGrad1: Color(0xFFFFB24D),
    warmGrad2: Color(0xFFF08A1C),
    error: Color(0xFFFF5F5A),
    card: Color(0x0BFFFFFF),
    cardShadow: [
      BoxShadow(color: Color(0x12FFFFFF), spreadRadius: 1),
      BoxShadow(color: Color(0xE6000000), blurRadius: 80, offset: Offset(0, 40), spreadRadius: -40),
    ],
    pop: Color(0xFF161012),
    mono: Color(0x59000000),
    glow1: Color(0x8CA01E37),
    glow2: Color(0x59782814),
    nav: Color(0xD11E1618),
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
