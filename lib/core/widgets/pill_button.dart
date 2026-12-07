import 'package:material_ui/material_ui.dart';

import '../../app/theme.dart';

enum PillVariant { primary, warm, neutral, danger }

/// Fully rounded button. `primary` and `warm` use the Wakel-style vertical
/// gradient with a coloured drop shadow; `neutral` is a hairline surface.
class PillButton extends StatelessWidget {
  const PillButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.trailing,
    this.variant = PillVariant.primary,
    this.big = false,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  /// Text shown at the end (e.g. the price on "Add to cart").
  final String? trailing;
  final PillVariant variant;
  final bool big;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final enabled = onPressed != null;
    final (List<Color>? gradient, Color fg, Color? shadow, Color? fill) = switch (variant) {
      PillVariant.primary => ([t.accent1, t.accent2], t.onAccent, t.accent2, null),
      PillVariant.warm => ([t.warmGrad1, t.warmGrad2], Colors.white, t.warmGrad2, null),
      PillVariant.neutral => (null, t.tx, null, t.s2),
      PillVariant.danger => (null, t.error, null, Colors.transparent),
    };
    final height = big ? 54.0 : 44.0;
    final textStyle = Theme.of(context).textTheme.labelLarge?.copyWith(
          color: fg,
          fontSize: big ? 16.5 : 14.5,
          fontWeight: FontWeight.w500,
        );

    final content = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: trailing == null ? MainAxisAlignment.center : MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[Icon(icon, size: 19, color: fg), const SizedBox(width: 6)],
              Flexible(child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: textStyle)),
            ],
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: 10),
          Text(trailing!, style: textStyle?.copyWith(fontSize: 14, fontFeatures: const [FontFeature.tabularFigures()])),
        ],
      ],
    );

    return Opacity(
      opacity: enabled ? 1 : .45,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(99),
          gradient: gradient == null ? null : LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: gradient),
          color: fill,
          border: variant == PillVariant.neutral ? Border.all(color: t.bd) : null,
          boxShadow: shadow == null || !enabled
              ? null
              : [BoxShadow(color: shadow.withValues(alpha: .55), blurRadius: 22, offset: const Offset(0, 10), spreadRadius: -10)],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(99),
          child: InkWell(
            borderRadius: BorderRadius.circular(99),
            onTap: onPressed,
            child: Container(
              height: height,
              padding: EdgeInsets.symmetric(horizontal: big ? 22 : 16),
              alignment: Alignment.center,
              child: content,
            ),
          ),
        ),
      ),
    );
  }
}

/// Selectable pill used for categories and settings choices.
class PillChip extends StatelessWidget {
  const PillChip({super.key, required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? t.tx : t.s2,
        shape: StadiumBorder(side: BorderSide(color: selected ? Colors.transparent : t.bd)),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: selected ? t.bg : t.t2,
                    fontWeight: FontWeight.w500,
                    fontSize: 13.5,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Small rounded count next to section titles.
class CountBadge extends StatelessWidget {
  const CountBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      constraints: const BoxConstraints(minWidth: 22),
      height: 20,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      alignment: Alignment.center,
      decoration: BoxDecoration(color: t.brandSoft, borderRadius: BorderRadius.circular(99)),
      child: Text(
        '$count',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: t.brand, fontWeight: FontWeight.w600, fontSize: 12),
      ),
    );
  }
}

enum TagTone { warm, brand, ok }

/// Tinted icon square + coloured label + muted meta on the far side.
class TagRow extends StatelessWidget {
  const TagRow({super.key, required this.icon, required this.label, this.meta, this.tone = TagTone.brand});

  final IconData icon;
  final String label;
  final String? meta;
  final TagTone tone;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final (Color fg, Color bg) = switch (tone) {
      TagTone.warm => (t.warm, t.warmSoft),
      TagTone.brand => (t.brand, t.brandSoft),
      TagTone.ok => (t.ok, t.okSoft),
    };
    final theme = Theme.of(context).textTheme;
    return Row(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(9)),
          child: Icon(icon, size: 17, color: fg),
        ),
        const SizedBox(width: 8),
        Text(label, style: theme.labelLarge?.copyWith(color: fg, fontWeight: FontWeight.w600, fontSize: 13.5)),
        const Spacer(),
        if (meta != null) Text(meta!, style: theme.bodySmall?.copyWith(color: t.t3, fontSize: 12)),
      ],
    );
  }
}
