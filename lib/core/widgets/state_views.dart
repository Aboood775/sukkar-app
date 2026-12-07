import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/gen/app_localizations.dart';
import '../../app/theme.dart';
import '../errors/error_message.dart';
import 'pill_button.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) => const Center(
    child: Padding(padding: EdgeInsets.all(24), child: CircularProgressIndicator()),
  );
}

/// Icon + title + body + optional action, used for empty and error states.
class MessageView extends StatelessWidget {
  const MessageView({
    super.key,
    required this.icon,
    required this.title,
    this.body,
    this.actionLabel,
    this.actionIcon,
    this.onAction,
    this.isError = false,
  });

  final IconData icon;
  final String title;
  final String? body;
  final String? actionLabel;
  final IconData? actionIcon;
  final VoidCallback? onAction;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = context.tokens;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _Illustration(icon: icon, isError: isError),
            const SizedBox(height: 18),
            Text(
              title,
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            if (body != null) ...[
              const SizedBox(height: 6),
              Text(
                body!,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(color: t.t2),
              ),
            ],
            if (onAction != null && actionLabel != null) ...[
              const SizedBox(height: 18),
              PillButton(
                label: actionLabel!,
                icon: actionIcon ?? Icons.refresh_rounded,
                variant: isError ? PillVariant.neutral : PillVariant.primary,
                onPressed: onAction,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Soft layered "illustration" around an icon: halo rings, a gradient badge
/// and a few sprinkles, drawn in the app's palette (no image assets).
class _Illustration extends StatelessWidget {
  const _Illustration({required this.icon, required this.isError});

  final IconData icon;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final (Color a, Color b, Color fg) = isError
        ? (t.error.withValues(alpha: .18), t.error.withValues(alpha: .32), t.error)
        : (t.accent1, t.accent2, t.onAccent);
    Widget dot(double size, Color color) => Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
    return SizedBox(
      width: 150,
      height: 130,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 128,
            height: 128,
            decoration: BoxDecoration(color: t.brandSoft.withValues(alpha: .45), shape: BoxShape.circle),
          ),
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(color: t.brandSoft, shape: BoxShape.circle),
          ),
          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [a, b]),
              boxShadow: [BoxShadow(color: b.withValues(alpha: .35), blurRadius: 18, offset: const Offset(0, 8))],
            ),
            child: Icon(icon, size: 32, color: fg),
          ),
          Positioned(top: 10, left: 18, child: dot(10, t.warm.withValues(alpha: .7))),
          Positioned(top: 26, right: 12, child: dot(7, t.accent2)),
          Positioned(bottom: 16, left: 30, child: dot(6, t.brand.withValues(alpha: .5))),
          Positioned(
            bottom: 8,
            right: 34,
            child: Icon(Icons.auto_awesome, size: 16, color: t.warm.withValues(alpha: .8)),
          ),
        ],
      ),
    );
  }
}

class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.error, this.onRetry});

  final Object error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return MessageView(
      icon: Icons.wifi_off_rounded,
      title: l10n.errorTitle,
      body: errorMessage(l10n, error),
      actionLabel: l10n.retry,
      onAction: onRetry,
      isError: true,
    );
  }
}

/// Renders loading / error / data for an [AsyncValue].
class AsyncValueView<T> extends StatelessWidget {
  const AsyncValueView({super.key, required this.value, required this.data, this.onRetry, this.loading});

  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final VoidCallback? onRetry;
  final Widget? loading;

  @override
  Widget build(BuildContext context) {
    return switch (value) {
      AsyncData(:final value) => data(value),
      AsyncError(:final error) => ErrorView(error: error, onRetry: onRetry),
      _ => loading ?? const LoadingView(),
    };
  }
}
