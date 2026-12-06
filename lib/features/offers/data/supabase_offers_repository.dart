import 'package:json_annotation/json_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../domain/offer.dart';

part 'supabase_offers_repository.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class OfferDto {
  OfferDto({
    required this.id,
    required this.titleAr,
    required this.titleEn,
    this.subtitleAr,
    this.subtitleEn,
    this.imageUrl,
    this.occasion,
    this.productIds = const [],
    required this.startsAt,
    required this.endsAt,
  });

  factory OfferDto.fromJson(Map<String, dynamic> json) => _$OfferDtoFromJson(json);

  final String id;
  final String titleAr;
  final String titleEn;
  final String? subtitleAr;
  final String? subtitleEn;
  final String? imageUrl;
  final String? occasion;
  final List<String> productIds;
  final DateTime startsAt;
  final DateTime endsAt;

  Offer toEntity() => Offer(
        id: id,
        titleAr: titleAr,
        titleEn: titleEn,
        subtitleAr: subtitleAr,
        subtitleEn: subtitleEn,
        imageUrl: imageUrl,
        occasion: occasion,
        productIds: productIds,
        startsAt: startsAt,
        endsAt: endsAt,
      );
}

class SupabaseOffersRepository implements OffersRepository {
  SupabaseOffersRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<List<Offer>> fetchActiveOffers(DateTime now) async {
    final iso = now.toUtc().toIso8601String();
    final rows = await _client
        .from('offers')
        .select()
        .lte('starts_at', iso)
        .gte('ends_at', iso)
        .order('starts_at', ascending: true);
    return rows.map((row) => OfferDto.fromJson(row).toEntity()).toList();
  }

  @override
  Future<Offer?> fetchOffer(String id) async {
    final row = await _client.from('offers').select().eq('id', id).maybeSingle();
    return row == null ? null : OfferDto.fromJson(row).toEntity();
  }
}

@Riverpod(keepAlive: true)
OffersRepository offersRepository(Ref ref) =>
    SupabaseOffersRepository(ref.watch(supabaseClientProvider));
