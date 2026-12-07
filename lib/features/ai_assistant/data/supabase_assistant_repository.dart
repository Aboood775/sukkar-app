import 'package:latlong2/latlong.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../../cart/domain/cart_line.dart';
import '../domain/assistant.dart';

part 'supabase_assistant_repository.g.dart';

/// Talks to the `ai-assistant` Edge Function; the LLM key never reaches the app.
class SupabaseAssistantRepository implements AssistantRepository {
  SupabaseAssistantRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<AssistantReply> send({
    required List<ChatTurn> history,
    required List<CartLine> cart,
    required String locale,
    LatLng? location,
  }) async {
    final FunctionResponse response;
    try {
      response = await _client.functions.invoke('ai-assistant', body: {
        'messages': [
          for (final turn in history) {'role': turn.fromUser ? 'user' : 'assistant', 'text': turn.text},
        ],
        'cart': [
          for (final line in cart)
            {
              'product_id': line.productId,
              'option_id': line.optionId,
              'qty': line.quantity,
              'name': [line.nameAr, ?line.optionNameAr].join(' - '),
            },
        ],
        'locale': locale,
        if (location != null) 'location': {'lat': location.latitude, 'lng': location.longitude},
      });
    } on FunctionException catch (e) {
      final code = e.details is Map ? (e.details as Map)['error'] : null;
      throw AssistantException(
        switch ((e.status, code)) {
          (_, 'not_configured') => AssistantFailure.notConfigured,
          (429, _) || (_, 'rate_limited') => AssistantFailure.rateLimited,
          _ => AssistantFailure.unknown,
        },
        e,
      );
    }
    return parseReply(response.data);
  }

  static AssistantReply parseReply(Object? data) {
    final map = data is Map ? data.cast<String, dynamic>() : const <String, dynamic>{};
    return AssistantReply(
      text: (map['text'] as String? ?? '').trim(),
      actions: [
        for (final a in (map['actions'] as List? ?? const []).cast<Map>())
          if (a['type'] == 'add')
            CartAction(CartLine(
              productId: a['product_id'] as String,
              optionId: a['option_id'] as String?,
              nameAr: a['name_ar'] as String,
              nameEn: a['name_en'] as String,
              optionNameAr: a['option_name_ar'] as String?,
              optionNameEn: a['option_name_en'] as String?,
              unitPrice: (a['unit_price'] as num).toDouble(),
              imageUrl: a['image_url'] as String?,
              quantity: (a['qty'] as num).toInt(),
            )),
      ],
      products: [
        for (final p in (map['products'] as List? ?? const []).cast<Map>())
          AssistantProduct(
            id: p['id'] as String,
            nameAr: p['name_ar'] as String,
            nameEn: p['name_en'] as String,
            price: (p['price'] as num).toDouble(),
            imageUrl: p['image_url'] as String?,
          ),
      ],
    );
  }
}

@Riverpod(keepAlive: true)
AssistantRepository assistantRepository(Ref ref) => SupabaseAssistantRepository(ref.watch(supabaseClientProvider));
