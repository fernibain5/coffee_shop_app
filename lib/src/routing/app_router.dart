import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rxdart/rxdart.dart';
import 'package:coffee_shop_app/src/common_widgets/scaffold_with_nav_bar.dart';
import 'package:coffee_shop_app/src/common_widgets/staff_shell.dart';
import 'package:coffee_shop_app/src/features/account/presentation/account_screen.dart';
import 'package:coffee_shop_app/src/features/auth/application/auth_service.dart';
import 'package:coffee_shop_app/src/features/auth/presentation/login_screen.dart';
import 'package:coffee_shop_app/src/features/auth/presentation/register_screen.dart';
import 'package:coffee_shop_app/src/features/catalog/presentation/catalog_screen.dart';
import 'package:coffee_shop_app/src/features/orders/presentation/orders_screen.dart';
import 'package:coffee_shop_app/src/features/pos/presentation/pos_screen.dart';
import 'package:coffee_shop_app/src/features/pos/presentation/product_customization_screen.dart';
import 'package:coffee_shop_app/src/features/queue/presentation/queue_screen.dart';
import 'package:coffee_shop_app/src/features/staff_auth/application/staff_auth_service.dart';
import 'package:coffee_shop_app/src/features/staff_auth/presentation/staff_login_screen.dart';
import 'package:coffee_shop_app/src/features/staff_history/presentation/staff_history_screen.dart';
import 'package:coffee_shop_app/src/features/staff_settings/presentation/staff_settings_screen.dart';
import 'package:coffee_shop_app/src/routing/go_router_refresh_stream.dart';
import 'package:coffee_shop_app/src/routing/not_found_screen.dart';
import 'package:coffee_shop_app/src/utils/platform_utils.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

// Customer shell keys
final _shellNavCatalogKey =
    GlobalKey<NavigatorState>(debugLabel: 'shell_catalog');
final _shellNavOrdersKey =
    GlobalKey<NavigatorState>(debugLabel: 'shell_orders');
final _shellNavAccountKey =
    GlobalKey<NavigatorState>(debugLabel: 'shell_account');

// Staff shell keys
final _staffShellNavPosKey =
    GlobalKey<NavigatorState>(debugLabel: 'staff_pos');
final _staffShellNavQueueKey =
    GlobalKey<NavigatorState>(debugLabel: 'staff_queue');
final _staffShellNavHistoryKey =
    GlobalKey<NavigatorState>(debugLabel: 'staff_history');
final _staffShellNavSettingsKey =
    GlobalKey<NavigatorState>(debugLabel: 'staff_settings');

enum AppRoute {
  // Customer routes
  login,
  register,
  catalog,
  orders,
  account,
  // Staff routes
  staffLogin,
  pos,
  productCustomization,
  queue,
  staffHistory,
  staffSettings,
}

final goRouterProvider = Provider<GoRouter>((ref) {
  final authService = ref.watch(authServiceProvider);
  final staffAuthService = ref.watch(staffAuthServiceProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: isDesktopPlatform ? '/staff/login' : '/',
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final path = state.uri.path;

      if (isDesktopPlatform) {
        final isAuth = staffAuthService.currentAuthStatus ==
            AuthenticationStatus.authenticated;
        if (isAuth && path == '/staff/login') return '/pos';
        if (!isAuth && path != '/staff/login') return '/staff/login';
        return null;
      } else {
        final isAuth = authService.currentAuthStatus ==
            AuthenticationStatus.authenticated;
        const publicPaths = {'/', '/register'};
        if (isAuth && path == '/') return '/catalog';
        if (!isAuth && !publicPaths.contains(path)) return '/';
        return null;
      }
    },
    refreshListenable: GoRouterRefreshStream(
      Rx.merge([authService.authStream, staffAuthService.authStream]),
    ),
    routes: [
      // ── Customer routes (mobile) ────────────────────────────────────────
      GoRoute(
        path: '/',
        name: AppRoute.login.name,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: AppRoute.register.name,
        builder: (context, state) => const RegisterScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            ScaffoldWithNavBar(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            navigatorKey: _shellNavCatalogKey,
            routes: [
              GoRoute(
                path: '/catalog',
                name: AppRoute.catalog.name,
                pageBuilder: (_, state) =>
                    const NoTransitionPage(child: CatalogScreen()),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _shellNavOrdersKey,
            routes: [
              GoRoute(
                path: '/orders',
                name: AppRoute.orders.name,
                pageBuilder: (_, state) =>
                    const NoTransitionPage(child: OrdersScreen()),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _shellNavAccountKey,
            routes: [
              GoRoute(
                path: '/account',
                name: AppRoute.account.name,
                pageBuilder: (_, state) =>
                    const NoTransitionPage(child: AccountScreen()),
              ),
            ],
          ),
        ],
      ),

      // ── Staff routes (desktop) ──────────────────────────────────────────
      GoRoute(
        path: '/staff/login',
        name: AppRoute.staffLogin.name,
        builder: (context, state) => const StaffLoginScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            StaffShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            navigatorKey: _staffShellNavPosKey,
            routes: [
              GoRoute(
                path: '/pos',
                name: AppRoute.pos.name,
                pageBuilder: (_, state) =>
                    const NoTransitionPage(child: PosScreen()),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _staffShellNavQueueKey,
            routes: [
              GoRoute(
                path: '/queue',
                name: AppRoute.queue.name,
                pageBuilder: (_, state) =>
                    const NoTransitionPage(child: QueueScreen()),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _staffShellNavHistoryKey,
            routes: [
              GoRoute(
                path: '/staff/history',
                name: AppRoute.staffHistory.name,
                pageBuilder: (_, state) =>
                    const NoTransitionPage(child: StaffHistoryScreen()),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _staffShellNavSettingsKey,
            routes: [
              GoRoute(
                path: '/staff/settings',
                name: AppRoute.staffSettings.name,
                pageBuilder: (_, state) =>
                    const NoTransitionPage(child: StaffSettingsScreen()),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/pos/product/:productId',
        name: AppRoute.productCustomization.name,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => ProductCustomizationScreen(
          productId: state.pathParameters['productId']!,
        ),
      ),
    ],
    errorBuilder: (context, state) => const NotFoundScreen(),
  );
});
