import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../domain/checkout.dart';

part 'supabase_checkout_repository.g.dart';

class SupabaseCheckoutRepository implements CheckoutRepository {
  SupabaseCheckoutRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<PlacedOrder> placeOrder(PlaceOrderRequest request) async {
    await _ensureSession();
    try {
      final id = await _client.rpc<String>('place_order', params: {
        'p_branch_id': request.branchId,
        'p_type': request.type.dbValue,
        'p_address': request.address,
        'p_notes': request.notes,
        // Only ids and quantities go to the server; it prices every line.
        'p_items': [
          for (final line in request.lines)
            {'product_id': line.productId, 'option_id': line.optionId, 'qty': line.quantity},
        ],
      });
      final order = await fetchOrder(id);
      if (order == null) throw const CheckoutException(CheckoutFailure.unknown);
      return order;
    } on PostgrestException catch (e) {
      throw CheckoutException(_mapPostgrest(e), e);
    }
  }

  @override
  Future<PlacedOrder?> fetchOrder(String id) async {
    final row = await _client
        .from('orders')
        .select('id, branch_id, type, total, created_at')
        .eq('id', id)
        .maybeSingle();
    if (row == null) return null;
    return PlacedOrder(
      id: row['id'] as String,
      branchId: row['branch_id'] as String,
      type: row['type'] == 'pickup' ? OrderType.pickup : OrderType.delivery,
      total: (row['total'] as num).toDouble(),
      createdAt: DateTime.parse(row['created_at'] as String),
    );
  }

  /// Orders belong to a user. Until email sign-in exists (Phase 4) the app
  /// uses an anonymous Supabase session, which Phase 4 can upgrade in place.
  Future<void> _ensureSession() async {
    if (_client.auth.currentSession != null) return;
    try {
      await _client.auth.signInAnonymously();
    } on AuthException catch (e) {
      throw CheckoutException(CheckoutFailure.session, e);
    }
  }

  static CheckoutFailure _mapPostgrest(PostgrestException e) => switch (e.message) {
        'unavailable_item' => CheckoutFailure.itemUnavailable,
        'invalid_item' ||
        'invalid_quantity' ||
        'empty_cart' ||
        'too_many_items' ||
        'address_required' ||
        'invalid_branch' ||
        'invalid_order_type' =>
          CheckoutFailure.invalidOrder,
        'not_authenticated' => CheckoutFailure.session,
        _ => CheckoutFailure.unknown,
      };
}

@Riverpod(keepAlive: true)
CheckoutRepository checkoutRepository(Ref ref) =>
    SupabaseCheckoutRepository(ref.watch(supabaseClientProvider));
