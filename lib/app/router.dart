import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../features/about/presentation/about_screen.dart';
import '../features/ai_assistant/presentation/assistant_screen.dart';
import '../features/auth/presentation/auth_providers.dart';
import '../features/auth/presentation/auth_screen.dart';
import '../features/branches/presentation/branches_screen.dart';
import '../features/cart/presentation/cart_screen.dart';
import '../features/checkout/presentation/checkout_screen.dart';
import '../features/checkout/presentation/order_placed_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/menu/presentation/menu_screen.dart';
import '../features/offers/presentation/offer_screen.dart';
import '../features/orders/presentation/order_details_screen.dart';
import '../features/orders/presentation/orders_screen.dart';
import '../features/product/presentation/product_hero.dart';
import '../features/product/presentation/product_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/splash/presentation/splash_screen.dart';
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
  static const branches = '/branches';
  static const about = '/about';

  /// The map in pick mode: returns the chosen branch (used by checkout).
  static const branchesPick = '/branches?pick=1';
  static const checkout = '/checkout';

  static String product(String id) => '/product/$id';
  static String offer(String id) => '/offer/$id';
  static String orderPlaced(String id) => '/order/$id/placed';
  static String order(String id) => '/order/$id';

  /// Sign in / sign up: the first screen until there is an account.
  static const auth = '/auth';

  /// Animated logo shown on launch.
  static const splash = '/splash';
}

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  // The whole app sits behind an account, like any shop app: signed out →
  // the sign-in screen; signed in → Home. Re-run on every sign in / out.
  final signedIn = ValueNotifier(ref.read(isSignedInProvider));
  ref.listen(isSignedInProvider, (_, next) => signedIn.value = next);
  ref.onDispose(signedIn.dispose);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: signedIn,
    redirect: (context, state) {
      // Read the provider itself: it is always current, the notifier may lag.
      final isSignedIn = ref.read(isSignedInProvider);
      final location = state.matchedLocation;
      // The splash moves on by itself once its animation ends.
      if (location == AppRoutes.splash) return null;
      final atAuth = location == AppRoutes.auth;
      if (!isSignedIn) return atAuth ? null : AppRoutes.auth;
      if (atAuth) return AppRoutes.home;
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
        builder: (context, state) => ProductScreen(
          productId: state.pathParameters['id']!,
          hero: state.extra is ProductHero ? state.extra! as ProductHero : null,
        ),
      ),
      GoRoute(
        path: '/offer/:id',
        builder: (context, state) => OfferScreen(offerId: state.pathParameters['id']!),
      ),
      GoRoute(path: AppRoutes.about, builder: (context, state) => const AboutScreen()),
      GoRoute(
        path: AppRoutes.branches,
        builder: (context, state) => BranchesScreen(pickMode: state.uri.queryParameters['pick'] == '1'),
      ),
      GoRoute(path: AppRoutes.cart, builder: (context, state) => const CartScreen()),
      GoRoute(path: AppRoutes.checkout, builder: (context, state) => const CheckoutScreen()),
      GoRoute(path: AppRoutes.splash, builder: (context, state) => const SplashScreen()),
      GoRoute(
        path: AppRoutes.auth,
        // Fade in from the splash rather than sliding.
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          transitionDuration: const Duration(milliseconds: 450),
          child: const AuthScreen(),
          transitionsBuilder: (context, animation, _, child) => FadeTransition(opacity: animation, child: child),
        ),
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
