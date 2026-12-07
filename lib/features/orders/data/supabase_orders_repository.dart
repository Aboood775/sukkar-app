import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../../checkout/domain/checkout.dart';
import '../domain/order.dart';

part 'supabase_orders_repository.g.dart';

class SupabaseOrdersRepository implements OrdersRepository {
  SupabaseOrdersRepository(this._client);

  final SupabaseClient _client;

  static const _columns = 'id, type, status, total, address, notes, created_at, branch_id, '
      'branches(name_ar, name_en), '
      'order_items(product_id, qty, unit_price, '
      'products(name_ar, name_en, image_url), product_options(name_ar, name_en))';

  static Order _fromRow(Map<String, dynamic> row) {
    final branch = row['branches'] as Map<String, dynamic>?;
    final items = (row['order_items'] as List<dynamic>? ?? const []).cast<Map<String, dynamic>>();
    return Order(
      id: row['id'] as String,
      type: row['type'] == 'pickup' ? OrderType.pickup : OrderType.delivery,
      status: OrderStatus.fromDb(row['status'] as String?),
      total: (row['total'] as num).toDouble(),
      createdAt: DateTime.parse(row['created_at'] as String).toLocal(),
      branchId: row['branch_id'] as String,
      branchNameAr: branch?['name_ar'] as String? ?? '',
      branchNameEn: branch?['name_en'] as String? ?? '',
      address: row['address'] as String?,
      notes: row['notes'] as String?,
      items: [
        for (final item in items)
          OrderItem(
            productId: item['product_id'] as String,
            nameAr: (item['products'] as Map?)?['name_ar'] as String? ?? '',
            nameEn: (item['products'] as Map?)?['name_en'] as String? ?? '',
            imageUrl: (item['products'] as Map?)?['image_url'] as String?,
            optionNameAr: (item['product_options'] as Map?)?['name_ar'] as String?,
            optionNameEn: (item['product_options'] as Map?)?['name_en'] as String?,
            quantity: item['qty'] as int,
            unitPrice: (item['unit_price'] as num).toDouble(),
          ),
      ],
    );
  }

  @override
  Future<List<Order>> fetchOrders() async {
    // RLS limits rows to the signed-in user's own orders.
    final rows = await _client.from('orders').select(_columns).order('created_at', ascending: false).limit(50);
    return rows.map(_fromRow).toList();
  }

  @override
  Future<Order?> fetchOrder(String id) async {
    final row = await _client.from('orders').select(_columns).eq('id', id).maybeSingle();
    return row == null ? null : _fromRow(row);
  }

  @override
  Stream<Map<String, OrderStatus>> watchStatuses(String userId) => _client
      .from('orders')
      .stream(primaryKey: ['id'])
      .eq('user_id', userId)
      .map((rows) => {for (final r in rows) r['id'] as String: OrderStatus.fromDb(r['status'] as String?)});
}

@Riverpod(keepAlive: true)
OrdersRepository ordersRepository(Ref ref) => SupabaseOrdersRepository(ref.watch(supabaseClientProvider));
