import 'dart:convert';

import 'package:elabd_concept/core/storage/preferences.dart';
import 'package:elabd_concept/features/cart/domain/cart_line.dart';
import 'package:elabd_concept/features/cart/presentation/cart_providers.dart';
import 'package:elabd_concept/features/checkout/domain/checkout.dart';
import 'package:elabd_concept/features/checkout/presentation/checkout_providers.dart';
import 'package:elabd_concept/features/profile/domain/profile.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fakes.dart';

CartLine line(String product, {String? option, double price = 100, int qty = 1}) => CartLine(
      productId: product,
      optionId: option,
      nameAr: product,
      nameEn: product,
      unitPrice: price,
      quantity: qty,
    );

Future<ProviderContainer> container([Map<String, Object> prefs = const {}]) async {
  SharedPreferences.setMockInitialValues(prefs);
  final sp = await SharedPreferences.getInstance();
  final c = ProviderContainer(overrides: [sharedPreferencesProvider.overrideWithValue(sp)]);
  addTearDown(c.dispose);
  return c;
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  group('Cart', () {
    test('same product + option merges; a different option is a new line', () async {
      final c = await container();
      final cart = c.read(cartProvider.notifier);
      cart.add(line('cake', option: 'medium', qty: 1));
      cart.add(line('cake', option: 'medium', qty: 2));
      cart.add(line('cake', option: 'large'));

      final lines = c.read(cartProvider);
      expect(lines, hasLength(2));
      expect(lines.first.quantity, 3);
      expect(c.read(cartCountProvider), 4);
    });

    test('decrement to zero removes the line; quantity is capped', () async {
      final c = await container();
      final cart = c.read(cartProvider.notifier);
      cart.add(line('a'));
      cart.decrement('a:-');
      expect(c.read(cartProvider), isEmpty);

      cart.add(line('b', qty: 49));
      cart.increment('b:-');
      cart.increment('b:-');
      expect(c.read(cartProvider).single.quantity, maxLineQuantity);
    });

    test('subtotal sums line totals', () async {
      final c = await container();
      final cart = c.read(cartProvider.notifier);
      cart.add(line('a', price: 360));
      cart.add(line('b', price: 35, qty: 3));
      expect(c.read(cartSubtotalProvider), 465);
    });

    test('persists across restarts and survives corrupt data', () async {
      final c = await container();
      c.read(cartProvider.notifier).add(line('basbousa', option: 'kilo', price: 360));
      final saved = (await SharedPreferences.getInstance()).getString('cart_v1')!;

      final restored = await container({'cart_v1': saved});
      expect(restored.read(cartProvider).single.optionId, 'kilo');

      final corrupt = await container({'cart_v1': '{not json'});
      expect(corrupt.read(cartProvider), isEmpty);
      expect(jsonDecode(saved), isA<List<dynamic>>());
    });
  });

  group('Checkout form', () {
    test('delivery needs a branch and an address; pickup only a branch', () {
      const empty = CheckoutFormState();
      expect(empty.missing, {CheckoutField.branch, CheckoutField.address});

      const delivery = CheckoutFormState(branchId: 'b', address: '  ');
      expect(delivery.missing, {CheckoutField.address});

      const pickup = CheckoutFormState(type: OrderType.pickup, branchId: 'b');
      expect(pickup.isComplete, isTrue);
    });
  });

  testWidgets('add to cart → checkout → order placed', (tester) async {
    usePhoneSize(tester);
    final checkout = FakeCheckoutRepository();
    // No saved address, so the form starts empty.
    final profile = FakeProfileRepository()..stored = const Profile(id: 'u-1');
    await tester.pumpWidget(await testApp(checkout: checkout, profile: profile));
    await tester.pumpAndSettle();

    // Product: one kilo of basbousa, twice.
    await tapVisible(tester, find.text('بسبوسة').first);
    await tapVisible(tester, find.text('كيلو'));
    await tester.tap(find.byIcon(Icons.add_rounded).last);
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('أضف للسلة'));
    expect(find.text('اتضاف للسلة'), findsOneWidget);

    // Cart
    await tapVisible(tester, find.text('عرض السلة'));
    expect(find.text('السلة'), findsWidgets);
    expect(find.text('720 ج.م'), findsWidgets);
    await tapVisible(tester, find.text('كمّل الطلب'));

    // Checkout: reviewing without input shows what's missing.
    await tapVisible(tester, find.text('راجع الطلب'));
    expect(find.text('اكتب عنوان التوصيل'), findsOneWidget);

    await tapVisible(tester, find.text('اختار الفرع').first);
    await tapVisible(tester, find.text('فرع الزقازيق'));
    await tester.enterText(find.byType(TextField).first, 'شارع الجلاء، الدور 3');
    await tester.pumpAndSettle();

    await tapVisible(tester, find.text('راجع الطلب'));
    expect(find.text('أكّد طلبك'), findsOneWidget);
    await tapVisible(tester, find.text('أكّد الطلب'));

    // Success screen, and the cart is empty again.
    expect(find.text('طلبك وصل!'), findsOneWidget);
    expect(find.text('#A3F2'), findsOneWidget);
    final request = checkout.lastRequest!;
    expect(request.type, OrderType.delivery);
    expect(request.branchId, 'b-zagazig');
    expect(request.lines.single.quantity, 2);
    expect(request.lines.single.optionId, 'o-k');

    await tapVisible(tester, find.text('رجوع للرئيسية'));
    expect(find.text('عرض السلة'), findsNothing);
  });
}
