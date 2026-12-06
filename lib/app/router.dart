import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../features/ai_assistant/presentation/assistant_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/menu/presentation/menu_screen.dart';
import '../features/offers/presentation/offer_screen.dart';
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

  static String product(String id) => '/product/$id';
  static String offer(String id) => '/offer/$id';
}

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  return GoRouter(
    initialLocation: AppRoutes.home,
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
    ],
  );
}

StatefulShellBranch _branch(String path, Widget Function(GoRouterState state) screen) =>
    StatefulShellBranch(
      routes: [GoRoute(path: path, builder: (context, state) => screen(state))],
    );
