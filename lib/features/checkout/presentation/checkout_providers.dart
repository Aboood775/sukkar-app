import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../cart/presentation/cart_providers.dart';
import '../../orders/presentation/orders_providers.dart';
import '../data/supabase_checkout_repository.dart';
import '../domain/checkout.dart';

part 'checkout_providers.freezed.dart';
part 'checkout_providers.g.dart';

enum CheckoutField { branch, address }

@freezed
abstract class CheckoutFormState with _$CheckoutFormState {
  const CheckoutFormState._();

  const factory CheckoutFormState({
    @Default(OrderType.delivery) OrderType type,
    String? branchId,
    @Default('') String address,
    @Default('') String notes,
  }) = _CheckoutFormState;

  /// Fields that still need input before the order can be placed.
  Set<CheckoutField> get missing => {
        if (branchId == null) CheckoutField.branch,
        if (type == OrderType.delivery && address.trim().isEmpty) CheckoutField.address,
      };

  bool get isComplete => missing.isEmpty;
}

@Riverpod(keepAlive: true)
class CheckoutForm extends _$CheckoutForm {
  @override
  CheckoutFormState build() => const CheckoutFormState();

  void setType(OrderType type) => state = state.copyWith(type: type);
  void setBranch(String branchId) => state = state.copyWith(branchId: branchId);
  void setAddress(String address) => state = state.copyWith(address: address);
  void setNotes(String notes) => state = state.copyWith(notes: notes);
}

/// Sends the cart as an order. `AsyncData(null)` = idle; `AsyncData(order)` =
/// placed (cart cleared); `AsyncError` = failed (cart kept).
@riverpod
class PlaceOrder extends _$PlaceOrder {
  @override
  FutureOr<PlacedOrder?> build() => null;

  Future<PlacedOrder?> submit() async {
    final form = ref.read(checkoutFormProvider);
    final lines = ref.read(cartProvider);
    if (!form.isComplete || lines.isEmpty) return null;

    state = const AsyncLoading();
    final result = await AsyncValue.guard(
      () => ref.read(checkoutRepositoryProvider).placeOrder(
            PlaceOrderRequest(
              branchId: form.branchId!,
              type: form.type,
              address: form.type == OrderType.delivery ? form.address.trim() : null,
              notes: form.notes.trim().isEmpty ? null : form.notes.trim(),
              lines: lines,
            ),
          ),
    );
    if (!ref.mounted) return null;
    state = result;
    if (result case AsyncData(:final value)) {
      ref.read(cartProvider.notifier).clear();
      ref.invalidate(myOrdersProvider);
      ref.read(checkoutFormProvider.notifier).setNotes('');
      return value;
    }
    return null;
  }

  void reset() => state = const AsyncData(null);
}

@riverpod
Future<PlacedOrder?> placedOrder(Ref ref, String orderId) =>
    ref.watch(checkoutRepositoryProvider).fetchOrder(orderId);
