import 'package:go_router/go_router.dart';

import '../models/product.dart';
import '../screens/favorites_screen.dart';
import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import '../screens/product_details.dart';

bool isLoggedIn = false;

final GoRouter appRouter = GoRouter(
  initialLocation: isLoggedIn ? '/home' : '/login',
  redirect: (context, state) {
    final goingToLogin = state.matchedLocation == '/login';

    if (!isLoggedIn && !goingToLogin) {
      return '/login';
    }

    if (isLoggedIn && goingToLogin) {
      return '/home';
    }

    return null;
  },
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/favorites',
      builder: (context, state) => const FavoritesScreen(),
    ),
    GoRoute(
      path: '/details',
      builder: (context, state) {
        final product = state.extra as Product;
        return ProductDetails(product: product);
      },
    ),
  ],
);