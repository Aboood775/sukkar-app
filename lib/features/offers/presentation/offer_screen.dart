import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/widgets/glass.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../menu/presentation/widgets/product_grid.dart';
import 'offers_providers.dart';
import 'widgets/offer_card.dart';

class OfferScreen extends ConsumerWidget {
  const OfferScreen({super.key, required this.offerId});

  final String offerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final data = ref.watch(offerWithProductsProvider(offerId));

    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 6, 18, 4),
                child: Row(
                  children: [
                    RoundIconButton(
                      icon: Icons.arrow_back_rounded,
                      tooltip: l10n.back,
                      onPressed: () => context.canPop() ? context.pop() : context.go(AppRoutes.home),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: AsyncValueView(
                  value: data,
                  onRetry: () => ref.invalidate(offerWithProductsProvider(offerId)),
                  data: (value) {
                    if (value == null) {
                      return MessageView(
                        icon: Icons.local_offer_outlined,
                        title: l10n.emptyProductsTitle,
                        actionLabel: l10n.backToMenu,
                        actionIcon: Icons.menu_book_outlined,
                        onAction: () => context.go(AppRoutes.menu),
                      );
                    }
                    return CustomScrollView(
                      slivers: [
                        SliverPadding(
                          padding: const EdgeInsets.fromLTRB(18, 8, 18, 0),
                          sliver: SliverToBoxAdapter(
                            child: OfferCard(
                              offer: value.offer,
                              onOpen: () {},
                            ),
                          ),
                        ),
                        SliverToBoxAdapter(
                          child: SectionHeader(title: l10n.offerProductsTitle, count: value.products.length),
                        ),
                        if (value.products.isEmpty)
                          SliverFillRemaining(
                            hasScrollBody: false,
                            child: MessageView(icon: Icons.cake_outlined, title: l10n.emptyProductsTitle),
                          )
                        else
                          ProductSliverGrid(products: value.products, bottomPadding: 32),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
