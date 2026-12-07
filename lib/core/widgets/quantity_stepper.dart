import 'package:material_ui/material_ui.dart';

import '../../app/theme.dart';

/// Compact − n + pill. In RTL the "+" sits on the right, like the design.
class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    super.key,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
    this.canIncrement = true,
    this.decrementIcon = Icons.remove_rounded,
  });

  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final bool canIncrement;

  /// E.g. a bin icon when the next tap removes the line.
  final IconData decrementIcon;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    Widget button(IconData icon, VoidCallback? onTap, {bool filled = false}) => Material(
          color: filled ? t.tx : t.s2,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox.square(
              dimension: 30,
              child: Icon(icon, size: 17, color: filled ? t.bg : t.tx),
            ),
          ),
        );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        button(Icons.add_rounded, canIncrement ? onIncrement : null, filled: true),
        SizedBox(
          width: 30,
          child: Text(
            '$quantity',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        button(decrementIcon, onDecrement),
      ],
    );
  }
}
