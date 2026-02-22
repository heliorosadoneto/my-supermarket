import 'package:app_supermercado/config/routes/app_shell.dart';
import 'package:app_supermercado/features/auth/presentation/pages/login_page.dart';
import 'package:app_supermercado/features/auth/presentation/pages/profile_page.dart';
import 'package:app_supermercado/features/auth/presentation/pages/register_page.dart';
import 'package:app_supermercado/features/cart/presentation/pages/cart_page.dart';
import 'package:app_supermercado/features/checkout/presentation/pages/checkout_page.dart';
import 'package:app_supermercado/features/home/presentation/pages/home_page.dart';
import 'package:app_supermercado/features/products/presentation/pages/products_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: '/',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          final loc = state.uri.path;
          int index = 0;
          if (loc.startsWith('/products')) index = 1;
          if (loc.startsWith('/profile')) index = 2;
          return AppShell(
            selectedIndex: index,
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: '/',
            pageBuilder: (context, state) => _buildPage(
              state,
              const HomePage(),
            ),
          ),
          GoRoute(
            path: '/products',
            pageBuilder: (context, state) => _buildPage(
              state,
              const ProductsPage(),
            ),
          ),
          GoRoute(
            path: '/profile',
            pageBuilder: (context, state) => _buildPage(
              state,
              const ProfilePage(),
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/cart',
        pageBuilder: (context, state) => _buildPage(
          state,
          const CartPage(),
        ),
      ),
      GoRoute(
        path: '/auth/login',
        pageBuilder: (context, state) => _buildPage(
          state,
          const LoginPage(),
        ),
      ),
      GoRoute(
        path: '/auth/register',
        pageBuilder: (context, state) => _buildPage(
          state,
          const RegisterPage(),
        ),
      ),
      GoRoute(
        path: '/checkout',
        pageBuilder: (context, state) => _buildPage(
          state,
          const CheckoutPage(),
        ),
      ),
    ],
  );
}

const Duration _kPageTransitionDuration = Duration(milliseconds: 280);

CustomTransitionPage<void> _buildPage(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: _kPageTransitionDuration,
    reverseTransitionDuration: _kPageTransitionDuration,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curvedAnimation = CurvedAnimation(
        parent: animation,
        curve: Curves.easeInOutCubic,
        reverseCurve: Curves.easeInOutCubic,
      );
      return FadeTransition(
        opacity: curvedAnimation,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.02, 0),
            end: Offset.zero,
          ).animate(curvedAnimation),
          child: child,
        ),
      );
    },
  );
}
