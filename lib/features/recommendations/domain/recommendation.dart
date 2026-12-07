/// One "recommended for you" pick with the reason shown under it.
class Recommendation {
  const Recommendation({required this.productId, required this.reasonAr, required this.reasonEn});

  final String productId;
  final String reasonAr;
  final String reasonEn;

  Map<String, Object?> toJson() => {'product_id': productId, 'reason_ar': reasonAr, 'reason_en': reasonEn};

  factory Recommendation.fromJson(Map<String, dynamic> json) => Recommendation(
        productId: json['product_id'] as String,
        reasonAr: json['reason_ar'] as String? ?? '',
        reasonEn: json['reason_en'] as String? ?? '',
      );
}

class Recommendations {
  const Recommendations({required this.items, this.occasionAr, this.occasionEn});

  final List<Recommendation> items;

  /// The occasion the picks lean on (e.g. "رمضان كريم"), if any.
  final String? occasionAr;
  final String? occasionEn;

  Map<String, Object?> toJson() => {
        'items': [for (final i in items) i.toJson()],
        'occasion': occasionAr == null ? null : {'title_ar': occasionAr, 'title_en': occasionEn},
      };

  factory Recommendations.fromJson(Map<String, dynamic> json) {
    final occasion = json['occasion'] as Map?;
    return Recommendations(
      items: [
        for (final i in (json['items'] as List? ?? const []).cast<Map>()) Recommendation.fromJson(i.cast()),
      ],
      occasionAr: occasion?['title_ar'] as String?,
      occasionEn: occasion?['title_en'] as String?,
    );
  }
}

abstract interface class RecommendationsRepository {
  Future<Recommendations> fetch();
}
