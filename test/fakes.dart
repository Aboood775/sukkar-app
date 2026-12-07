import 'dart:async';

import 'package:elabd_concept/app/app.dart';
import 'package:elabd_concept/features/ai_assistant/data/speech_input.dart';
import 'package:elabd_concept/features/ai_assistant/data/supabase_assistant_repository.dart';
import 'package:elabd_concept/features/recommendations/data/supabase_recommendations_repository.dart';
import 'package:elabd_concept/features/recommendations/domain/recommendation.dart';
import 'package:elabd_concept/features/ai_assistant/domain/assistant.dart';
import 'package:elabd_concept/features/cart/domain/cart_line.dart';
import 'package:elabd_concept/features/auth/data/supabase_auth_repository.dart';
import 'package:elabd_concept/features/auth/domain/auth.dart';
import 'package:elabd_concept/features/orders/data/supabase_orders_repository.dart';
import 'package:elabd_concept/features/orders/domain/order.dart';
import 'package:elabd_concept/features/profile/data/supabase_profile_repository.dart';
import 'package:elabd_concept/features/profile/domain/profile.dart';
import 'package:elabd_concept/core/storage/preferences.dart';
import 'package:elabd_concept/features/branches/data/supabase_branches_repository.dart';
import 'package:elabd_concept/features/branches/data/geolocator_location_repository.dart';
import 'package:elabd_concept/features/branches/domain/branch.dart';
import 'package:elabd_concept/features/branches/domain/geo.dart';
import 'package:elabd_concept/features/branches/presentation/branches_providers.dart';
import 'package:latlong2/latlong.dart';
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

const downtown = Branch(
  id: 'b-downtown',
  nameAr: 'فرع وسط البلد',
  nameEn: 'Downtown',
  cityAr: 'القاهرة',
  cityEn: 'Cairo',
  address: 'شارع طلعت حرب',
  lat: 30.0478,
  lng: 31.2389,
  phone: '+20 100 000 0001',
  openingHours: '09:00-01:00',
);

class FakeBranchesRepository implements BranchesRepository {
  @override
  Future<List<Branch>> fetchBranches() async => [downtown, zagazig];
}

/// Puts the phone in Zagazig, or fails with [failure].
class FakeLocationRepository implements LocationRepository {
  FakeLocationRepository({this.failure});

  final LocationFailure? failure;
  LocationFailure? openedSettingsFor;

  @override
  Future<LatLng> currentLocation() async {
    if (failure case final f?) throw LocationException(f);
    return const LatLng(30.587, 31.502);
  }

  @override
  Future<void> openSettings(LocationFailure failure) async => openedSettingsFor = failure;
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

const testUser = AppUser(id: 'u-1', email: 'mona@example.com');

/// In-memory auth. `password` is the only accepted password; sign-up with
/// [confirmEmail] behaves like Supabase with email confirmation on.
class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({this.user, this.confirmEmail = false});

  AppUser? user;
  final bool confirmEmail;
  final _changes = StreamController<AppUser?>.broadcast();
  String? lastSignUpName;

  void _set(AppUser? user) {
    this.user = user;
    _changes.add(user);
  }

  @override
  AppUser? get currentUser => user;

  @override
  Stream<AppUser?> watchUser() async* {
    yield user;
    yield* _changes.stream;
  }

  @override
  Future<void> signIn({required String email, required String password}) async {
    if (password != 'password') throw const AuthFailureException(AuthFailure.invalidCredentials);
    _set(AppUser(id: 'u-1', email: email));
  }

  @override
  Future<SignUpResult> signUp({
    required String email,
    required String password,
    required String fullName,
    String? phone,
  }) async {
    lastSignUpName = fullName;
    if (confirmEmail) return SignUpResult.confirmationSent;
    _set(AppUser(id: 'u-1', email: email));
    return SignUpResult.signedIn;
  }

  @override
  Future<void> resendConfirmation(String email) async {}

  @override
  Future<void> signOut() async => _set(null);
}

class FakeProfileRepository implements ProfileRepository {
  Profile? stored;

  @override
  Future<Profile?> fetchProfile(String userId) async =>
      stored ?? Profile(id: userId, fullName: 'منى', defaultAddress: 'شارع الجلاء');

  @override
  Future<Profile> updateProfile(Profile profile) async => stored = profile;
}

Order sampleOrder({OrderStatus status = OrderStatus.pending}) => Order(
      id: 'b7c1e000-0000-4000-8000-000000000002',
      type: OrderType.delivery,
      status: status,
      total: 720,
      createdAt: DateTime(2026, 12, 7, 18, 30),
      branchId: 'b-zagazig',
      branchNameAr: 'فرع الزقازيق',
      branchNameEn: 'Zagazig',
      address: 'شارع الجلاء',
      items: const [
        OrderItem(
          productId: 'p-basbousa',
          nameAr: 'بسبوسة',
          nameEn: 'Basbousa',
          optionNameAr: 'كيلو',
          optionNameEn: 'One kilo',
          quantity: 2,
          unitPrice: 360,
        ),
      ],
    );

/// Orders with a controllable "realtime" status stream.
class FakeOrdersRepository implements OrdersRepository {
  FakeOrdersRepository([List<Order>? orders]) : orders = orders ?? [sampleOrder()];

  final List<Order> orders;
  final statuses = StreamController<Map<String, OrderStatus>>.broadcast();

  /// Simulates staff changing the status in the database.
  void push(String id, OrderStatus status) => statuses.add({id: status});

  @override
  Future<List<Order>> fetchOrders() async => orders;

  @override
  Future<Order?> fetchOrder(String id) async => orders.where((o) => o.id == id).firstOrNull;

  @override
  Stream<Map<String, OrderStatus>> watchStatuses(String userId) => statuses.stream;
}

/// Replies with [reply], or throws [failure] once if set.
class FakeAssistantRepository implements AssistantRepository {
  FakeAssistantRepository({this.failure});

  AssistantFailure? failure;
  final sent = <List<ChatTurn>>[];

  @override
  Future<AssistantReply> send({
    required List<ChatTurn> history,
    required List<CartLine> cart,
    required String locale,
    LatLng? location,
  }) async {
    sent.add(history);
    if (failure case final f?) {
      failure = null;
      throw AssistantException(f);
    }
    return const AssistantReply(
      text: 'ضفتلك نص كيلو بسبوسة.',
      products: [AssistantProduct(id: 'p-basbousa', nameAr: 'بسبوسة', nameEn: 'Basbousa', price: 90)],
      actions: [
        CartAction(CartLine(
          productId: 'p-basbousa',
          optionId: 'o-h',
          nameAr: 'بسبوسة',
          nameEn: 'Basbousa',
          optionNameAr: 'نص كيلو',
          optionNameEn: 'Half kilo',
          unitPrice: 180,
        )),
      ],
    );
  }
}

/// Hears [words] while "listening".
class FakeSpeechInput implements SpeechInput {
  FakeSpeechInput({this.words = 'عايز كنافة', this.failure});

  final String words;
  final SpeechFailure? failure;
  String? languageCode;

  @override
  Future<void> start({required String languageCode, required void Function(String text) onText}) async {
    if (failure case final f?) throw SpeechException(f);
    this.languageCode = languageCode;
    onText(words);
  }

  @override
  Future<String> stop() async => words;

  @override
  Future<void> cancel() async {}
}

class FakeRecommendationsRepository implements RecommendationsRepository {
  FakeRecommendationsRepository({this.fail = false});

  final bool fail;
  int calls = 0;

  @override
  Future<Recommendations> fetch() async {
    calls++;
    if (fail) throw Exception('down');
    return const Recommendations(
      occasionAr: 'دفا الشتا',
      occasionEn: 'Winter',
      items: [
        Recommendation(productId: 'p-cake', reasonAr: 'عشان بتحب الشوكولاتة', reasonEn: 'You love chocolate'),
        Recommendation(productId: 'p-basbousa', reasonAr: 'مناسبة لدفا الشتا', reasonEn: 'Winter warmer'),
      ],
    );
  }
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
Future<Widget> testApp({
  FakeAssistantRepository? assistant,
  FakeSpeechInput? speech,
  FakeRecommendationsRepository? recommendations,
  FakeLocationRepository? location,
  FakeCheckoutRepository? checkout,
  FakeAuthRepository? auth,
  FakeOrdersRepository? orders,
  FakeProfileRepository? profile,
}) async {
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
      authRepositoryProvider.overrideWithValue(auth ?? FakeAuthRepository(user: testUser)),
      ordersRepositoryProvider.overrideWithValue(orders ?? FakeOrdersRepository()),
      profileRepositoryProvider.overrideWithValue(profile ?? FakeProfileRepository()),
      locationRepositoryProvider.overrideWithValue(location ?? FakeLocationRepository()),
      mapTilesEnabledProvider.overrideWithValue(false),
      assistantRepositoryProvider.overrideWithValue(assistant ?? FakeAssistantRepository()),
      speechInputProvider.overrideWithValue(speech ?? FakeSpeechInput()),
      recommendationsRepositoryProvider.overrideWithValue(recommendations ?? FakeRecommendationsRepository()),
    ],
    child: const ElAbdApp(),
  );
}

/// Bottom navigation tabs are icon buttons labelled by tooltip.
Future<void> openTab(WidgetTester tester, String label) async {
  await tester.tap(find.byTooltip(label));
  await tester.pumpAndSettle();
}
