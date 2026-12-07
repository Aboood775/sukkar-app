import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/router.dart';
import '../../../../app/theme.dart';
import '../../../../core/utils/localized.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../../menu/presentation/widgets/product_card.dart';
import '../recommendations_providers.dart';

/// "مقترح ليك" on Home: horizontal cards, each with why it was picked.
/// Quietly hides itself when there's nothing to show or the call failed —
/// the rest of Home still works.
class RecommendedRow extends ConsumerWidget {
  const RecommendedRow({super.key});

  static const _cardWidth = 168.0;
  static const _height = 268.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.tokens;
    final theme = Theme.of(context);
    final picks = ref.watch(recommendedProductsProvider);
    final occasion = ref.watch(myRecommendationsProvider).value;
    final occasionName = occasion == null ? null : context.pickOrNull(occasion.occasionAr, occasion.occasionEn);

    final items = picks.value;
    if (picks.hasError || (items != null && items.isEmpty)) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: l10n.recommendedTitle),
        if (occasionName != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 8),
            child: Row(
              children: [
                Icon(Icons.auto_awesome, size: 15, color: t.brand),
                const SizedBox(width: 6),
                Text(l10n.recommendedFor(occasionName), style: theme.textTheme.bodySmall?.copyWith(color: t.t2)),
              ],
            ),
          ),
        SizedBox(
          height: _height,
          child: items == null
              ? ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  itemCount: 3,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (_, _) => Container(
                    width: _cardWidth,
                    decoration: BoxDecoration(color: t.s1, borderRadius: BorderRadius.circular(22)),
                  ),
                )
              : ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (context, i) {
                    final pick = items[i];
                    return SizedBox(
                      width: _cardWidth,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: ProductCard(
                              product: pick.product,
                              onTap: () => context.push(AppRoutes.product(pick.product.id)),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(color: t.brandSoft, borderRadius: BorderRadius.circular(99)),
                            child: Text(
                              context.pick(pick.reason.reasonAr, pick.reason.reasonEn),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.labelSmall?.copyWith(color: t.brand, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
