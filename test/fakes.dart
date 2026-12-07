import 'package:elabd_concept/app/app.dart';
import 'package:elabd_concept/core/storage/preferences.dart';
import 'package:elabd_concept/features/branches/data/supabase_branches_repository.dart';
import 'package:elabd_concept/features/branches/domain/branch.dart';
import 'package:elabd_concept/features/checkout/data/supabase_checkout_repository.dart';
import 'package:elabd_concept/features/checkout/domain/checkout.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:elabd_concept/features/menu/data/supabase_menu_repository.dart';
import 'package:elabd_concept/features/menu/domain/entities.dart';
import 'package:elabd_concept/features/menu/domain/menu_repository.dart';
import 'package:elabd_concept/features/offers/data/supabase_offers_repository.dart';
import 'package:elabd_concept/features/offers/domain/offer.dart';
import 'package:elabd_concept/features/product/data/supabase_product_repository.dart';
import 'package:elabd_concept/features/product/domain/product_details.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

// Images are null on purpose: tests never hit the network.
const oriental = Category(id: 'c-oriental', slug: 'oriental', nameAr: 'حلويات شرقية', nameEn: 'Oriental sweets');
const cakes = Category(id: 'c-cakes', slug: 'cakes', nameAr: 'تورت', nameEn: 'Cakes', sortOrder: 1);

const basbousa = Product(
  id: 'p-basbousa',
  categoryId: 'c-oriental',
  slug: 'basbousa',
  nameAr: 'بسبوسة',
  nameEn: 'Basbousa',
  descriptionAr: 'بسبوسة بالسمن البلدي.',
  price: 90,
  tags: ['featured'],
  optionCount: 3,
);
const chocolateCake = Product(
  id: 'p-cake',
  categoryId: 'c-cakes',
  slug: 'chocolate-cake',
  nameAr: 'تورتة شوكولاتة',
  nameEn: 'Chocolate cake',
  price: 650,
  tags: ['featured'],
);

const basbousaOptions = [
  ProductOption(id: 'o-q', productId: 'p-basbousa', nameAr: 'ربع كيلو', nameEn: 'Quarter kilo'),
  ProductOption(id: 'o-h', productId: 'p-basbousa', nameAr: 'نص كيلو', nameEn: 'Half kilo', priceDelta: 90),
  ProductOption(id: 'o-k', productId: 'p-basbousa', nameAr: 'كيلو', nameEn: 'One kilo', priceDelta: 270),
];

class FakeMenuRepository implements MenuRepository {
  final products = [basbousa, chocolateCake];

  @override
  Future<List<Category>> fetchCategories() async => [oriental, cakes];

  @override
  Future<List<Product>> fetchFeatured({int limit = 8}) async =>
      products.where((p) => p.isFeatured).take(limit).toList();

  @override
  Future<List<Product>> fetchProducts({String? categoryId, String? query, List<String>? ids}) async {
    final term = (query ?? '').toLowerCase();
    return products
        .where((p) => categoryId == null || p.categoryId == categoryId)
        .where((p) => ids == null || ids.contains(p.id))
        .where((p) => term.isEmpty || p.nameAr.contains(term) || p.nameEn.toLowerCase().contains(term))
        .toList();
  }
}

class FakeProductRepository implements ProductRepository {
  @override
  Future<ProductDetails?> fetchProduct(String id) async => switch (id) {
        'p-basbousa' => const ProductDetails(product: basbousa, options: basbousaOptions),
        'p-cake' => const ProductDetails(product: chocolateCake),
        _ => null,
      };
}

class FakeOffersRepository implements OffersRepository {
  final offer = Offer(
    id: 'offer-1',
    titleAr: 'دفّي شتاك',
    titleEn: 'Warm up your winter',
    productIds: const ['p-basbousa'],
    startsAt: DateTime(2026),
    endsAt: DateTime(2030),
  );

  final birthday = Offer(
    id: 'offer-2',
    titleAr: 'عيد ميلاد سعيد',
    titleEn: 'Happy birthday',
    productIds: const ['p-cake'],
    startsAt: DateTime(2026),
    endsAt: DateTime(2030),
  );

  @override
  Future<List<Offer>> fetchActiveOffers(DateTime now) async => [offer, birthday];

  @override
  Future<Offer?> fetchOffer(String id) async => [offer, birthday].where((o) => o.id == id).firstOrNull;
}

const zagazig = Branch(
  id: 'b-zagazig',
  nameAr: 'فرع الزقازيق',
  nameEn: 'Zagazig',
  cityAr: 'الزقازيق',
  cityEn: 'Zagazig',
  address: 'شارع الجلاء',
  lat: 30.58,
  lng: 31.50,
);

class FakeBranchesRepository implements BranchesRepository {
  @override
  Future<List<Branch>> fetchBranches() async => [zagazig];
}

/// Records the last request and "prices" it like the server would.
class FakeCheckoutRepository implements CheckoutRepository {
  PlaceOrderRequest? lastRequest;
  final placed = <String, PlacedOrder>{};

  @override
  Future<PlacedOrder> placeOrder(PlaceOrderRequest request) async {
    lastRequest = request;
    final order = PlacedOrder(
      id: 'a3f2c0de-0000-4000-8000-000000000001',
      branchId: request.branchId,
      type: request.type,
      total: request.lines.fold(0, (sum, l) => sum + l.lineTotal),
      createdAt: DateTime(2026, 12, 7),
    );
    placed[order.id] = order;
    return order;
  }

  @override
  Future<PlacedOrder?> fetchOrder(String id) async => placed[id];
}

/// Phone-sized test surface (360×800 logical pixels).
void usePhoneSize(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

/// Scrolls [finder] into view, then taps it.
Future<void> tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

/// The real app wired to in-memory repositories and empty preferences.
Future<Widget> testApp({FakeCheckoutRepository? checkout}) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  return ProviderScope(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      menuRepositoryProvider.overrideWithValue(FakeMenuRepository()),
      productRepositoryProvider.overrideWithValue(FakeProductRepository()),
      offersRepositoryProvider.overrideWithValue(FakeOffersRepository()),
      branchesRepositoryProvider.overrideWithValue(FakeBranchesRepository()),
      checkoutRepositoryProvider.overrideWithValue(checkout ?? FakeCheckoutRepository()),
    ],
    child: const ElAbdApp(),
  );
}

/// Bottom navigation tabs are icon buttons labelled by tooltip.
Future<void> openTab(WidgetTester tester, String label) async {
  await tester.tap(find.byTooltip(label));
  await tester.pumpAndSettle();
}
