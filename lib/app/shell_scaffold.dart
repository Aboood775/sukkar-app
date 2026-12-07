import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/widgets/glass.dart';
import '../features/cart/presentation/widgets/cart_widgets.dart';
import '../l10n/gen/app_localizations.dart';
import 'theme.dart';

/// Space screens leave at the bottom so content clears the floating nav and
/// the cart bar above it.
const floatingNavClearance = 170.0;

/// Root scaffold: tab content over the app background, with Wakel's
/// floating pill navigation. The assistant tab is the warm "orb".
class ShellScaffold extends StatelessWidget {
  const ShellScaffold({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final items = [
      (Icons.home_outlined, Icons.home_rounded, l10n.navHome),
      (Icons.menu_book_outlined, Icons.menu_book_rounded, l10n.navMenu),
      (Icons.auto_awesome_outlined, Icons.auto_awesome, l10n.navAssistant),
      (Icons.receipt_long_outlined, Icons.receipt_long_rounded, l10n.navOrders),
      (Icons.person_outline_rounded, Icons.person_rounded, l10n.navProfile),
    ];

    // While typing, the keyboard owns the bottom of the screen: hide the nav.
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;

    return Scaffold(
      extendBody: true,
      body: AppBackground(child: shell),
      bottomNavigationBar: keyboardOpen
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Cart shortcut while browsing (home + menu tabs).
                    if (shell.currentIndex <= 1) const CartBar(),
                    Center(
                      heightFactor: 1,
                      child: _FloatingNav(
                        currentIndex: shell.currentIndex,
                        items: items,
                        onSelect: (index) => shell.goBranch(index, initialLocation: index == shell.currentIndex),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

class _FloatingNav extends StatelessWidget {
  const _FloatingNav({required this.currentIndex, required this.items, required this.onSelect});

  final int currentIndex;
  final List<(IconData, IconData, String)> items;
  final ValueChanged<int> onSelect;

  static const _orbIndex = 2;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: t.nav,
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: t.bd),
        boxShadow: t.cardShadow.skip(1).toList(),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            _NavButton(
              icon: i == currentIndex ? items[i].$2 : items[i].$1,
              label: items[i].$3,
              selected: i == currentIndex,
              orb: i == _orbIndex,
              onTap: () => onSelect(i),
            ),
          ],
        ],
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.icon,
    required this.label,
    required this.selected,
    required this.orb,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final bool orb;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final Decoration? decoration = switch ((orb, selected)) {
      (true, _) => BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(center: const Alignment(-.3, -.4), colors: [t.accent1, t.accent2]),
        boxShadow: selected
            ? [
                BoxShadow(
                  color: t.warmGrad2.withValues(alpha: .6),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                  spreadRadius: -4,
                ),
              ]
            : null,
      ),
      (false, true) => BoxDecoration(
        shape: BoxShape.circle,
        color: t.brand,
        boxShadow: [
          BoxShadow(
            color: t.brand.withValues(alpha: .55),
            blurRadius: 18,
            offset: const Offset(0, 8),
            spreadRadius: -6,
          ),
        ],
      ),
      _ => null,
    };
    final color = orb
        ? t.onAccent
        : selected
        ? t.onBrand
        : t.t2;

    return Semantics(
      selected: selected,
      button: true,
      label: label,
      child: Tooltip(
        message: label,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 46,
            height: 46,
            decoration: decoration,
            child: Icon(icon, size: 22, color: color),
          ),
        ),
      ),
    );
  }
}
