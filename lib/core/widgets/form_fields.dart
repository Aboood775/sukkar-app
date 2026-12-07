import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/theme.dart';
import 'glass.dart';

/// Section label above a field or card.
class FieldLabel extends StatelessWidget {
  const FieldLabel({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 18, 4, 8),
        child: Text(text, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 15)),
      );
}

/// Rounded brand-tinted square holding an icon.
class IconSquare extends StatelessWidget {
  const IconSquare({super.key, required this.icon, this.size = 36});

  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: t.brandSoft, borderRadius: BorderRadius.circular(size / 3)),
      child: Icon(icon, size: size * .55, color: t.brand),
    );
  }
}

/// Text field on a glass card with a leading icon square and an error line.
class GlassTextField extends StatelessWidget {
  const GlassTextField({
    super.key,
    required this.controller,
    required this.icon,
    required this.hint,
    this.onChanged,
    this.error,
    this.maxLines = 1,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.onSubmitted,
    this.suffix,
    this.textDirection,
    this.inputFormatters,
  });

  final TextEditingController controller;
  final IconData icon;
  final String hint;
  final ValueChanged<String>? onChanged;
  final String? error;
  final int maxLines;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final ValueChanged<String>? onSubmitted;
  final Widget? suffix;

  /// Force a direction, e.g. LTR for email and phone inside the RTL layout.
  final TextDirection? textDirection;
  final List<TextInputFormatter>? inputFormatters;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GlassCard(
          radius: 22,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          borderColor: error != null ? t.error : null,
          child: Row(
            crossAxisAlignment: maxLines > 1 ? CrossAxisAlignment.start : CrossAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(top: maxLines > 1 ? 6 : 0),
                child: IconSquare(icon: icon),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: controller,
                  onChanged: onChanged,
                  onSubmitted: onSubmitted,
                  minLines: 1,
                  maxLines: obscureText ? 1 : maxLines,
                  obscureText: obscureText,
                  keyboardType: keyboardType,
                  textInputAction: textInputAction,
                  autofillHints: autofillHints,
                  textDirection: textDirection,
                  inputFormatters: inputFormatters,
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: TextStyle(color: t.t3),
                    hintTextDirection: Directionality.of(context),
                    border: InputBorder.none,
                  ),
                ),
              ),
              ?suffix,
            ],
          ),
        ),
        if (error != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 8, top: 6),
            child: Text(error!, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: t.error)),
          ),
      ],
    );
  }
}
