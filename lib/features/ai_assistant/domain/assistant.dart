import 'package:latlong2/latlong.dart';

import '../../cart/domain/cart_line.dart';

/// A product the assistant asked to show as a card.
class AssistantProduct {
  const AssistantProduct({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.price,
    this.imageUrl,
  });

  final String id;
  final String nameAr;
  final String nameEn;
  final double price;
  final String? imageUrl;
}

/// "Add to cart" decided by the assistant; the app applies it locally.
class CartAction {
  const CartAction(this.line);

  final CartLine line;
}

class AssistantReply {
  const AssistantReply({required this.text, this.actions = const [], this.products = const []});

  final String text;
  final List<CartAction> actions;
  final List<AssistantProduct> products;
}

enum AssistantFailure { notConfigured, rateLimited, network, unknown }

class AssistantException implements Exception {
  const AssistantException(this.failure, [this.details]);

  final AssistantFailure failure;
  final Object? details;

  @override
  String toString() => 'AssistantException($failure, $details)';
}

/// One turn of conversation history sent back to the assistant.
typedef ChatTurn = ({bool fromUser, String text});

abstract interface class AssistantRepository {
  Future<AssistantReply> send({
    required List<ChatTurn> history,
    required List<CartLine> cart,
    required String locale,
    LatLng? location,
  });
}
