import 'package:material_ui/material_ui.dart';

import '../../app/theme.dart';
import 'pill_button.dart';

/// "Title [count] ........ See all" row, as in the Wakel home sections.
class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.count, this.actionLabel, this.onAction});

  final String title;
  final int? count;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(18, 18, 10, 10),
      child: Row(
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          if (count != null) ...[const SizedBox(width: 8), CountBadge(count: count!)],
          const Spacer(),
          if (actionLabel != null)
            TextButton(
              onPressed: onAction,
              style: TextButton.styleFrom(foregroundColor: t.t3, visualDensity: VisualDensity.compact),
              child: Text(actionLabel!, style: theme.textTheme.bodySmall?.copyWith(color: t.t3, fontSize: 13)),
            ),
        ],
      ),
    );
  }
}
