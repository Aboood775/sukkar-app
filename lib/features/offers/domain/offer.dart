import 'package:freezed_annotation/freezed_annotation.dart';

part 'offer.freezed.dart';

@freezed
abstract class Offer with _$Offer {
  const factory Offer({
    required String id,
    required String titleAr,
    required String titleEn,
    String? subtitleAr,
    String? subtitleEn,
    String? imageUrl,
    String? occasion,
    @Default(<String>[]) List<String> productIds,
    required DateTime startsAt,
    required DateTime endsAt,
  }) = _Offer;
}

abstract interface class OffersRepository {
  /// Offers whose window contains [now].
  Future<List<Offer>> fetchActiveOffers(DateTime now);

  Future<Offer?> fetchOffer(String id);
}
