import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/utils/localized.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/state_views.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../menu/presentation/widgets/product_grid.dart';
import 'offers_providers.dart';
import 'widgets/offers_carousel.dart';

class OfferScreen extends ConsumerWidget {
  const OfferScreen({super.key, required this.offerId});

  final String offerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final data = ref.watch(offerWithProductsProvider(offerId));

    return Scaffold(
      appBar: AppBar(
        title: Text(switch (data) {
          AsyncData(:final value?) => context.pick(value.offer.titleAr, value.offer.titleEn),
          _ => '',
        }),
      ),
      body: AsyncValueView(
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
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                  child: SizedBox(height: 170, child: OfferBanner(offer: value.offer, showCta: false)),
                ),
              ),
              SliverToBoxAdapter(child: SectionHeader(title: l10n.offerProductsTitle)),
              if (value.products.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: MessageView(icon: Icons.cake_outlined, title: l10n.emptyProductsTitle),
                )
              else
                ProductSliverGrid(products: value.products),
            ],
          );
        },
      ),
    );
  }
}
