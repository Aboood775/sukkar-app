import 'package:material_ui/material_ui.dart';

import '../../app/theme.dart';

/// Wakel-style glass surface: translucent fill, hairline border, soft long
/// shadow, and an optional coloured glow across the top edge.
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.radius = 26,
    this.glow,
    this.borderColor,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  /// Tint for the radial glow at the top (e.g. warm for offers).
  final Color? glow;

  /// Overrides the hairline border (e.g. brand for the live order card).
  final Color? borderColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final shape = BorderRadius.circular(radius);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: shape,
        boxShadow: [
          if (borderColor != null)
            BoxShadow(color: borderColor!.withValues(alpha: .35), blurRadius: 30, offset: const Offset(0, 16), spreadRadius: -16),
          ...t.cardShadow.skip(1),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: shape,
        clipBehavior: Clip.antiAlias,
        child: Ink(
          decoration: BoxDecoration(
            color: t.card,
            borderRadius: shape,
            border: Border.all(color: borderColor?.withValues(alpha: .5) ?? t.bd, width: borderColor == null ? 1 : 1.2),
            gradient: glow == null
                ? null
                : LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [glow!, t.card],
                    stops: const [0, .55],
                  ),
          ),
          child: InkWell(
            onTap: onTap,
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}

/// Screen background: base colour plus the soft tinted glows at the top.
class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child, this.glowStrength = 1});

  final Widget child;
  final double glowStrength;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return DecoratedBox(
      decoration: BoxDecoration(color: t.bg),
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 320,
            child: IgnorePointer(
              child: Opacity(
                opacity: glowStrength,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: const AlignmentDirectional(.4, -1).resolve(Directionality.of(context)),
                      radius: 1.1,
                      colors: [t.glow1, t.glow1.withValues(alpha: 0)],
                    ),
                  ),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: const AlignmentDirectional(-.9, -.8).resolve(Directionality.of(context)),
                        radius: .9,
                        colors: [t.glow2, t.glow2.withValues(alpha: 0)],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned.fill(child: child),
        ],
      ),
    );
  }
}

/// Round glass icon button (header actions, back buttons over photos).
class RoundIconButton extends StatelessWidget {
  const RoundIconButton({super.key, required this.icon, this.onPressed, this.tooltip, this.solid = false, this.dot});

  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;

  /// Opaque white fill, for use over photos.
  final bool solid;

  /// Small status dot in the corner (e.g. unread).
  final Color? dot;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final button = Material(
      color: solid ? Colors.white.withValues(alpha: .88) : t.card,
      shape: CircleBorder(side: BorderSide(color: solid ? Colors.transparent : t.bd)),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: SizedBox.square(
          dimension: 40,
          child: Icon(icon, size: 20, color: solid ? const Color(0xFF1B1012) : t.tx),
        ),
      ),
    );
    return Semantics(
      button: true,
      label: tooltip,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          tooltip == null ? button : Tooltip(message: tooltip, child: button),
          if (dot != null)
            PositionedDirectional(
              top: 8,
              end: 9,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: dot, shape: BoxShape.circle, border: Border.all(color: t.pop, width: 1.5)),
              ),
            ),
        ],
      ),
    );
  }
}
