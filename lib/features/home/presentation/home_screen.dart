import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../menu/presentation/menu_providers.dart';
import '../../menu/presentation/widgets/category_avatar.dart';
import '../../menu/presentation/widgets/product_card.dart';
import '../../offers/presentation/offers_providers.dart';
import '../../offers/presentation/widgets/offers_carousel.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final offers = ref.watch(activeOffersProvider);
    final categories = ref.watch(categoriesProvider);
    final featured = ref.watch(featuredProductsProvider);

    void openCategory(String categoryId) {
      ref.read(menuFilterProvider.notifier).selectCategory(categoryId);
      context.go(AppRoutes.menu);
    }

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(activeOffersProvider);
            ref.invalidate(categoriesProvider);
            ref.invalidate(featuredProductsProvider);
            await ref.read(featuredProductsProvider.future);
          },
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.homeGreeting,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      Text(
                        l10n.homeHeadline,
                        style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 12),
                      _SearchEntry(onTap: () => context.go(AppRoutes.menuSearch)),
                    ],
                  ),
                ),
              ),

              // Offers
              SliverToBoxAdapter(
                child: switch (offers) {
                  AsyncData(:final value) when value.isEmpty => const SizedBox.shrink(),
                  AsyncData(:final value) => OffersCarousel(offers: value),
                  AsyncError() => const SizedBox.shrink(),
                  _ => const SizedBox(height: 160, child: LoadingView()),
                },
              ),

              // Categories
              SliverToBoxAdapter(
                child: SectionHeader(
                  title: l10n.categoriesTitle,
                  actionLabel: l10n.seeAll,
                  onAction: () {
                    ref.read(menuFilterProvider.notifier).selectCategory(null);
                    context.go(AppRoutes.menu);
                  },
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 92,
                  child: AsyncValueView(
                    value: categories,
                    onRetry: () => ref.invalidate(categoriesProvider),
                    data: (items) => ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      itemCount: items.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 4),
                      itemBuilder: (context, index) => CategoryAvatar(
                        category: items[index],
                        onTap: () => openCategory(items[index].id),
                      ),
                    ),
                  ),
                ),
              ),

              // Featured
              SliverToBoxAdapter(child: SectionHeader(title: l10n.featuredTitle)),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 220,
                  child: AsyncValueView(
                    value: featured,
                    onRetry: () => ref.invalidate(featuredProductsProvider),
                    data: (items) => items.isEmpty
                        ? MessageView(icon: Icons.cake_outlined, title: l10n.emptyProductsTitle)
                        : ListView.separated(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.fromLTRB(16, 2, 16, 8),
                            itemCount: items.length,
                            separatorBuilder: (_, _) => const SizedBox(width: 12),
                            itemBuilder: (context, index) => ProductCard(
                              width: 150,
                              product: items[index],
                              onTap: () => context.push(AppRoutes.product(items[index].id)),
                            ),
                          ),
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 16)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Looks like a search field; opens the menu with the search box focused.
class _SearchEntry extends StatelessWidget {
  const _SearchEntry({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.surfaceContainerLowest,
      elevation: 1,
      shadowColor: colors.shadow.withValues(alpha: .2),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Icon(Icons.search, color: colors.onSurfaceVariant),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  AppLocalizations.of(context).searchHint,
                  style: TextStyle(color: colors.onSurfaceVariant),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
