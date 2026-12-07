import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../app/shell_scaffold.dart';
import '../../../app/theme.dart';
import '../../../core/utils/localized.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/pill_button.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../branches/data/supabase_branches_repository.dart';
import '../../cart/presentation/widgets/cart_widgets.dart';
import '../../menu/presentation/menu_providers.dart';
import '../../menu/presentation/widgets/product_grid.dart';
import '../../offers/presentation/offers_providers.dart';
import '../../offers/presentation/widgets/offer_card.dart';
import '../../recommendations/presentation/recommendations_providers.dart';
import '../../recommendations/presentation/widgets/recommended_row.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final offers = ref.watch(activeOffersProvider);
    final categories = ref.watch(categoriesProvider);
    final featured = ref.watch(featuredProductsProvider);
    final greeting = DateTime.now().hour < 12 ? l10n.greetingMorning : l10n.greetingEvening;

    void openCategory(String? categoryId) {
      ref.read(menuFilterProvider.notifier).selectCategory(categoryId);
      context.go(AppRoutes.menu);
    }

    return SafeArea(
      bottom: false,
      child: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(activeOffersProvider);
          ref.invalidate(categoriesProvider);
          ref.invalidate(featuredProductsProvider);
          ref.read(myRecommendationsProvider.notifier).refresh();
          await ref.read(featuredProductsProvider.future);
        },
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 0),
              sliver: SliverList.list(
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Align(alignment: AlignmentDirectional.centerStart, child: _DeliveryChip()),
                      ),
                      const SizedBox(width: 8),
                      const CartButton(),
                      const SizedBox(width: 8),
                      _AvatarButton(onTap: () => context.go(AppRoutes.profile)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(greeting, style: theme.textTheme.displaySmall),
                  Text(l10n.homeHeadline, style: theme.textTheme.bodyLarge?.copyWith(color: context.tokens.t2)),
                  const SizedBox(height: 14),
                  _SearchEntry(onTap: () => context.go(AppRoutes.menuSearch)),
                ],
              ),
            ),

            // Offers, as action cards
            ...switch (offers) {
              AsyncData(:final value) when value.isNotEmpty => [
                  SliverToBoxAdapter(child: SectionHeader(title: l10n.todayOffers, count: value.length)),
                  SliverToBoxAdapter(
                    child: OffersCarousel(
                      offers: value,
                      onOpen: (offer) => context.push(AppRoutes.offer(offer.id)),
                    ),
                  ),
                ],
              _ => const <Widget>[],
            },

            // Picked for this person (order history + occasion)
            const SliverToBoxAdapter(child: RecommendedRow()),

            // Categories as pills
            SliverToBoxAdapter(
              child: SectionHeader(
                title: l10n.categoriesTitle,
                actionLabel: l10n.seeAll,
                onAction: () => openCategory(null),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 38,
                child: switch (categories) {
                  AsyncData(:final value) => ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      itemCount: value.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 6),
                      itemBuilder: (context, index) => PillChip(
                        label: context.pick(value[index].nameAr, value[index].nameEn),
                        selected: false,
                        onTap: () => openCategory(value[index].id),
                      ),
                    ),
                  AsyncError() => const SizedBox.shrink(),
                  _ => const SizedBox.shrink(),
                },
              ),
            ),

            // Featured
            SliverToBoxAdapter(child: SectionHeader(title: l10n.featuredTitle)),
            switch (featured) {
              AsyncData(:final value) when value.isEmpty => SliverToBoxAdapter(
                  child: MessageView(icon: Icons.cake_outlined, title: l10n.emptyProductsTitle),
                ),
              AsyncData(:final value) => ProductSliverGrid(products: value, bottomPadding: floatingNavClearance, heroScope: 'home'),
              AsyncError(:final error) => SliverToBoxAdapter(
                  child: ErrorView(error: error, onRetry: () => ref.invalidate(featuredProductsProvider)),
                ),
              _ => const SliverToBoxAdapter(child: LoadingView()),
            },
          ],
        ),
      ),
    );
  }
}

/// Header pill (Wakel's "device" chip): delivery address + status dot.
/// Opens the branches map.
class _DeliveryChip extends ConsumerWidget {
  const _DeliveryChip();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final count = ref.watch(branchesProvider).value?.length;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return GlassCard(
      radius: 99,
      onTap: () => context.push(AppRoutes.branches),
      padding: const EdgeInsetsDirectional.fromSTEB(6, 6, 14, 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(color: t.s3, borderRadius: BorderRadius.circular(9)),
            child: Icon(Icons.storefront_outlined, size: 17, color: t.tx),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.branchesNearYou,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 13, height: 1.2),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: t.ok,
                        shape: BoxShape.circle,
                        boxShadow: [BoxShadow(color: t.okSoft, spreadRadius: 3)],
                      ),
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        count == null ? l10n.deliveryAvailable : l10n.branchesCountLabel(count),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(fontSize: 11, height: 1.2),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AvatarButton extends StatelessWidget {
  const _AvatarButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Semantics(
      button: true,
      label: AppLocalizations.of(context).navProfile,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(colors: [t.brand, t.brand2]),
            border: Border.all(color: t.pop, width: 2),
          ),
          child: Icon(Icons.person_rounded, color: t.onBrand, size: 22),
        ),
      ),
    );
  }
}

/// Looks like a search field; opens the menu with search focused.
class _SearchEntry extends StatelessWidget {
  const _SearchEntry({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return GlassCard(
      radius: 99,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      onTap: onTap,
      child: Row(
        children: [
          Icon(Icons.search_rounded, color: t.t3, size: 21),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              AppLocalizations.of(context).searchHint,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: t.t3),
            ),
          ),
        ],
      ),
    );
  }
}
