import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../auth/presentation/auth_providers.dart';
import '../data/supabase_orders_repository.dart';
import '../domain/order.dart';

part 'orders_providers.g.dart';

/// The signed-in user's orders (newest first); empty when signed out.
@riverpod
Future<List<Order>> myOrders(Ref ref) async {
  if (!ref.watch(isSignedInProvider)) return const [];
  return ref.watch(ordersRepositoryProvider).fetchOrders();
}

@riverpod
Future<Order?> orderDetails(Ref ref, String id) => ref.watch(ordersRepositoryProvider).fetchOrder(id);

/// Live order statuses for the signed-in user, pushed by Supabase Realtime.
@riverpod
Stream<Map<String, OrderStatus>> liveOrderStatuses(Ref ref) {
  final user = ref.watch(currentUserProvider);
  if (user == null || user.isAnonymous) return Stream.value(const {});
  return ref.watch(ordersRepositoryProvider).watchStatuses(user.id);
}

/// The freshest known status of [order]: the realtime value when it has
/// arrived, otherwise what was fetched.
@riverpod
OrderStatus orderStatus(Ref ref, Order order) =>
    ref.watch(liveOrderStatusesProvider).value?[order.id] ?? order.status;
