import 'package:material_ui/material_ui.dart';

/// Small accepted-card marks (Visa, Mastercard, Meeza), drawn with widgets
/// so no logo files ship with the app. Always laid out left-to-right.
class CardBrandBadges extends StatelessWidget {
  const CardBrandBadges({super.key});

  @override
  Widget build(BuildContext context) {
    return const Directionality(
      textDirection: TextDirection.ltr,
      child: Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [_Visa(), _Mastercard(), _Meeza()],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
        height: 26,
        constraints: const BoxConstraints(minWidth: 44),
        padding: const EdgeInsets.symmetric(horizontal: 7),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: const Color(0x1F000000)),
        ),
        // Center with widthFactor keeps the chip as narrow as its mark.
        child: Center(widthFactor: 1, child: child),
      );
}

class _Visa extends StatelessWidget {
  const _Visa();

  @override
  Widget build(BuildContext context) => const _Chip(
        child: Text(
          'VISA',
          style: TextStyle(
            color: Color(0xFF1A1F71),
            fontWeight: FontWeight.w900,
            fontStyle: FontStyle.italic,
            fontSize: 13,
            letterSpacing: .5,
            height: 1,
          ),
        ),
      );
}

class _Mastercard extends StatelessWidget {
  const _Mastercard();

  @override
  Widget build(BuildContext context) {
    Widget circle(Color c) => Container(width: 15, height: 15, decoration: BoxDecoration(color: c, shape: BoxShape.circle));
    return _Chip(
      child: SizedBox(
        width: 25,
        height: 15,
        child: Stack(
          children: [
            Positioned(left: 0, child: circle(const Color(0xFFEB001B))),
            Positioned(left: 10, child: circle(const Color(0xCCF79E1B))),
          ],
        ),
      ),
    );
  }
}

class _Meeza extends StatelessWidget {
  const _Meeza();

  @override
  Widget build(BuildContext context) => const _Chip(
        child: Text(
          'meeza',
          style: TextStyle(
            color: Color(0xFF0C7C59),
            fontWeight: FontWeight.w800,
            fontSize: 12,
            height: 1,
          ),
        ),
      );
}
