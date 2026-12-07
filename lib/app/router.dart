import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../features/ai_assistant/presentation/assistant_screen.dart';
import '../features/auth/presentation/auth_providers.dart';
import '../features/auth/presentation/auth_screen.dart';
import '../features/cart/presentation/cart_screen.dart';
import '../features/checkout/presentation/checkout_screen.dart';
import '../features/checkout/presentation/order_placed_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/menu/presentation/menu_screen.dart';
import '../features/offers/presentation/offer_screen.dart';
import '../features/orders/presentation/order_details_screen.dart';
import '../features/orders/presentation/orders_screen.dart';
import '../features/product/presentation/product_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import 'shell_scaffold.dart';

part 'router.g.dart';

abstract final class AppRoutes {
  static const home = '/';
  static const menu = '/menu';
  static const menuSearch = '/menu?search=1';
  static const assistant = '/assistant';
  static const orders = '/orders';
  static const profile = '/profile';

  static const cart = '/cart';
  static const checkout = '/checkout';

  static String product(String id) => '/product/$id';
  static String offer(String id) => '/offer/$id';
  static String orderPlaced(String id) => '/order/$id/placed';
  static String order(String id) => '/order/$id';

  /// Sign in / sign up; returns to [from] once signed in.
  static String auth({String? from}) =>
      from == null ? '/auth' : Uri(path: '/auth', queryParameters: {'from': from}).toString();

  /// Bottom-navigation tabs (they live under the pushed screens).
  static bool isTab(String location) =>
      const [home, menu, assistant, orders, profile].contains(Uri.parse(location).path);

  /// Screens that need a real (email) account.
  static bool requiresAccount(String location) =>
      location == checkout || location.startsWith('/order/');
}

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  // Re-run redirects whenever the user signs in or out. (Moving on after a
  // sign-in is the auth screen's job: it knows the stack it was pushed on.)
  final signedIn = ValueNotifier(ref.read(isSignedInProvider));
  ref.listen(isSignedInProvider, (_, next) => signedIn.value = next);
  ref.onDispose(signedIn.dispose);

  return GoRouter(
    initialLocation: AppRoutes.home,
    refreshListenable: signedIn,
    redirect: (context, state) {
      final location = state.matchedLocation;
      if (!signedIn.value && AppRoutes.requiresAccount(location)) {
        return AppRoutes.auth(from: state.uri.toString());
      }
      return null;
    },
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => ShellScaffold(shell: shell),
        branches: [
          _branch(AppRoutes.home, (_) => const HomeScreen()),
          _branch(
            AppRoutes.menu,
            (state) => MenuScreen(focusSearch: state.uri.queryParameters['search'] == '1'),
          ),
          _branch(AppRoutes.assistant, (_) => const AssistantScreen()),
          _branch(AppRoutes.orders, (_) => const OrdersScreen()),
          _branch(AppRoutes.profile, (_) => const ProfileScreen()),
        ],
      ),
      // Full-screen routes pushed above the bottom navigation.
      GoRoute(
        path: '/product/:id',
        builder: (context, state) => ProductScreen(productId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/offer/:id',
        builder: (context, state) => OfferScreen(offerId: state.pathParameters['id']!),
      ),
      GoRoute(path: AppRoutes.cart, builder: (context, state) => const CartScreen()),
      GoRoute(path: AppRoutes.checkout, builder: (context, state) => const CheckoutScreen()),
      GoRoute(
        path: '/auth',
        builder: (context, state) => AuthScreen(from: state.uri.queryParameters['from']),
      ),
      GoRoute(
        path: '/order/:id',
        builder: (context, state) => OrderDetailsScreen(orderId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/order/:id/placed',
        builder: (context, state) => OrderPlacedScreen(orderId: state.pathParameters['id']!),
      ),
    ],
  );
}

StatefulShellBranch _branch(String path, Widget Function(GoRouterState state) screen) =>
    StatefulShellBranch(
      routes: [GoRoute(path: path, builder: (context, state) => screen(state))],
    );
