// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supabase_offers_repository.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OfferDto _$OfferDtoFromJson(Map<String, dynamic> json) => OfferDto(
  id: json['id'] as String,
  titleAr: json['title_ar'] as String,
  titleEn: json['title_en'] as String,
  subtitleAr: json['subtitle_ar'] as String?,
  subtitleEn: json['subtitle_en'] as String?,
  imageUrl: json['image_url'] as String?,
  occasion: json['occasion'] as String?,
  productIds:
      (json['product_ids'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  startsAt: DateTime.parse(json['starts_at'] as String),
  endsAt: DateTime.parse(json['ends_at'] as String),
);

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(offersRepository)
final offersRepositoryProvider = OffersRepositoryProvider._();

final class OffersRepositoryProvider
    extends
        $FunctionalProvider<
          OffersRepository,
          OffersRepository,
          OffersRepository
        >
    with $Provider<OffersRepository> {
  OffersRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'offersRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$offersRepositoryHash();

  @$internal
  @override
  $ProviderElement<OffersRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OffersRepository create(Ref ref) {
    return offersRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OffersRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OffersRepository>(value),
    );
  }
}

String _$offersRepositoryHash() => r'f39e07e116d5ff98b46095a54854321e122b0e9a';
