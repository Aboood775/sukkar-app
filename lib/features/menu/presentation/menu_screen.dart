import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/shell_scaffold.dart';
import '../../../app/theme.dart';
import '../../../core/utils/localized.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/pill_button.dart';
import '../../../core/widgets/state_views.dart';
import '../../cart/presentation/widgets/cart_widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import 'menu_providers.dart';
import 'widgets/product_grid.dart';

class MenuScreen extends ConsumerStatefulWidget {
  const MenuScreen({super.key, this.focusSearch = false});

  /// Focus the search field when opened from the home search entry.
  final bool focusSearch;

  @override
  ConsumerState<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends ConsumerState<MenuScreen> {
  final _searchFocus = FocusNode();
  late final _searchController = TextEditingController(text: ref.read(menuFilterProvider).query);

  @override
  void initState() {
    super.initState();
    if (widget.focusSearch) _focusSearchSoon();
  }

  @override
  void didUpdateWidget(MenuScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.focusSearch && !oldWidget.focusSearch) _focusSearchSoon();
  }

  void _focusSearchSoon() =>
      WidgetsBinding.instance.addPostFrameCallback((_) => _searchFocus.requestFocus());

  @override
  void dispose() {
    _searchFocus.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final filter = ref.watch(menuFilterProvider);
    final filterNotifier = ref.read(menuFilterProvider.notifier);
    final categories = ref.watch(categoriesProvider);
    final products = ref.watch(menuProductsProvider);

    final t = context.tokens;

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
            child: Row(
              children: [
                Expanded(
                  child: Text(l10n.navMenu, style: Theme.of(context).textTheme.displaySmall?.copyWith(fontSize: 30)),
                ),
                const CartButton(),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 12),
            child: GlassCard(
              radius: 99,
              padding: const EdgeInsetsDirectional.only(start: 14, end: 4),
              child: TextField(
                controller: _searchController,
                focusNode: _searchFocus,
                textInputAction: TextInputAction.search,
                onChanged: filterNotifier.setQuery,
                decoration: InputDecoration(
                  hintText: l10n.searchHint,
                  hintStyle: TextStyle(color: t.t3),
                  border: InputBorder.none,
                  icon: Icon(Icons.search_rounded, color: t.t3),
                  suffixIcon: filter.query.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.close_rounded),
                          onPressed: () {
                            _searchController.clear();
                            filterNotifier.setQuery('');
                          },
                        ),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 38,
            child: switch (categories) {
              AsyncData(:final value) => ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  children: [
                    _CategoryChip(
                      label: l10n.allCategories,
                      selected: filter.categoryId == null,
                      onTap: () => filterNotifier.selectCategory(null),
                    ),
                    for (final category in value)
                      _CategoryChip(
                        label: context.pick(category.nameAr, category.nameEn),
                        selected: filter.categoryId == category.id,
                        onTap: () => filterNotifier.selectCategory(category.id),
                      ),
                  ],
                ),
              _ => const SizedBox.shrink(),
            },
          ),
          const SizedBox(height: 10),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => ref.refresh(menuProductsProvider.future),
              child: CustomScrollView(
                slivers: [
                  switch (products) {
                    AsyncData(:final value) when value.isEmpty => SliverFillRemaining(
                        hasScrollBody: false,
                        child: filter.query.isEmpty
                            ? MessageView(
                                icon: Icons.cake_outlined,
                                title: l10n.emptyProductsTitle,
                                body: l10n.emptyProductsBody,
                              )
                            : MessageView(
                                icon: Icons.search_off,
                                title: l10n.emptySearchTitle(filter.query),
                                body: l10n.emptySearchBody,
                              ),
                      ),
                    AsyncData(:final value) =>
                      ProductSliverGrid(products: value, bottomPadding: floatingNavClearance, heroScope: 'menu'),
                    AsyncError(:final error) => SliverFillRemaining(
                        hasScrollBody: false,
                        child: ErrorView(
                          error: error,
                          onRetry: () => ref.invalidate(menuProductsProvider),
                        ),
                      ),
                    _ => const SliverFillRemaining(hasScrollBody: false, child: LoadingView()),
                  },
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 6),
      child: PillChip(label: label, selected: selected, onTap: onTap),
    );
  }
}
