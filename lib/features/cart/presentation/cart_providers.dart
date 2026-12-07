import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/storage/preferences.dart';
import '../domain/cart_line.dart';

part 'cart_providers.g.dart';

const _cartKey = 'cart_v1';

/// The cart, persisted on the device. Adding the same product + option again
/// increases its quantity instead of adding a second line.
@Riverpod(keepAlive: true)
class Cart extends _$Cart {
  @override
  List<CartLine> build() {
    final raw = ref.watch(sharedPreferencesProvider).getString(_cartKey);
    if (raw == null) return const [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list.map((e) => CartLine.fromJson(e as Map<String, dynamic>)).toList();
    } on Object {
      // Corrupt or old-format data: start with an empty cart.
      return const [];
    }
  }

  void add(CartLine line) {
    final index = state.indexWhere((l) => l.key == line.key);
    if (index == -1) {
      if (state.length >= maxCartLines) return;
      _save([...state, line.copyWith(quantity: line.quantity.clamp(1, maxLineQuantity))]);
    } else {
      final existing = state[index];
      final quantity = (existing.quantity + line.quantity).clamp(1, maxLineQuantity);
      // Refresh the snapshot (price/name may have changed) and add quantity.
      _save([...state]..[index] = line.copyWith(quantity: quantity));
    }
  }

  void increment(String key) => _update(key, (q) => q + 1);

  /// Removes the line when the quantity drops to zero.
  void decrement(String key) => _update(key, (q) => q - 1);

  /// Takes [quantity] off a line (used to undo an assistant add); removes it at 0.
  void subtract(String key, int quantity) => _update(key, (q) => q - quantity);

  void remove(String key) => _save(state.where((l) => l.key != key).toList());

  void clear() => _save(const []);

  void _update(String key, int Function(int) change) {
    final next = <CartLine>[];
    for (final line in state) {
      if (line.key != key) {
        next.add(line);
        continue;
      }
      final quantity = change(line.quantity);
      if (quantity > 0) next.add(line.copyWith(quantity: quantity.clamp(1, maxLineQuantity)));
    }
    _save(next);
  }

  void _save(List<CartLine> lines) {
    state = lines;
    ref.read(sharedPreferencesProvider).setString(_cartKey, jsonEncode(lines.map((l) => l.toJson()).toList()));
  }
}

/// Total number of pieces in the cart (for badges).
@riverpod
int cartCount(Ref ref) => ref.watch(cartProvider).fold(0, (sum, line) => sum + line.quantity);

/// Estimated subtotal from the cart snapshot.
@riverpod
double cartSubtotal(Ref ref) => ref.watch(cartProvider).fold(0, (sum, line) => sum + line.lineTotal);
