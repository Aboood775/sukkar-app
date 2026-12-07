import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../menu/data/supabase_menu_repository.dart';
import '../../menu/domain/entities.dart';
import '../data/supabase_offers_repository.dart';
import '../domain/offer.dart';

part 'offers_providers.freezed.dart';
part 'offers_providers.g.dart';

@riverpod
Future<List<Offer>> activeOffers(Ref ref) =>
    ref.watch(offersRepositoryProvider).fetchActiveOffers(DateTime.now());

/// Offers the user tapped "Later" on during this session.
@Riverpod(keepAlive: true)
class DismissedOffers extends _$DismissedOffers {
  @override
  Set<String> build() => const {};

  void dismiss(String offerId) => state = {...state, offerId};
}

/// Active offers minus the ones dismissed this session.
@riverpod
Future<List<Offer>> visibleOffers(Ref ref) async {
  final dismissed = ref.watch(dismissedOffersProvider);
  final offers = await ref.watch(activeOffersProvider.future);
  return offers.where((offer) => !dismissed.contains(offer.id)).toList();
}

@freezed
abstract class OfferWithProducts with _$OfferWithProducts {
  const factory OfferWithProducts({
    required Offer offer,
    @Default(<Product>[]) List<Product> products,
  }) = _OfferWithProducts;
}

/// The offer and its products; `null` when the offer doesn't exist.
@riverpod
Future<OfferWithProducts?> offerWithProducts(Ref ref, String offerId) async {
  final offer = await ref.watch(offersRepositoryProvider).fetchOffer(offerId);
  if (offer == null) return null;
  final products = offer.productIds.isEmpty
      ? const <Product>[]
      : await ref.watch(menuRepositoryProvider).fetchProducts(ids: offer.productIds);
  return OfferWithProducts(offer: offer, products: products);
}
