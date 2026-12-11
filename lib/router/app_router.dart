import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shop_catalog/models/product.dart';
import 'package:shop_catalog/providers/auth_provider.dart';
import 'package:shop_catalog/providers/onboarding_provider.dart';
import 'package:shop_catalog/screens/favorites_screen.dart';
import 'package:shop_catalog/screens/home_screen.dart';
import 'package:shop_catalog/screens/login_screen.dart';
import 'package:shop_catalog/screens/onboarding_screen.dart';
import 'package:shop_catalog/screens/product_details_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String home = '/home';
  static const String favorites = '/favorites';
  static const String productBase = '/product';
  static const String productPattern = '/product/:id';

  static String product(int id) => '$productBase/$id';
}

final routerProvider = Provider<GoRouter>((ref) {
  // Tells go_router to re-run `redirect` whenever the app state changes.
  final refresh = ValueNotifier<int>(0);
  ref.listen(authProvider, (previous, next) => refresh.value++);
  ref.listen(onboardingProvider, (previous, next) => refresh.value++);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: AppRoutes.home,
    refreshListenable: refresh,
    redirect: (context, state) {
      final onboardingDone = ref.read(onboardingProvider);
      final isLoggedIn = ref.read(authProvider) != null;
      final location = state.matchedLocation;

      if (!onboardingDone) {
        return location == AppRoutes.onboarding ? null : AppRoutes.onboarding;
      }
      if (!isLoggedIn) {
        return location == AppRoutes.login ? null : AppRoutes.login;
      }

      final isEntryPage =
          location == AppRoutes.onboarding || location == AppRoutes.login;
      if (isEntryPage) return AppRoutes.home;

      final isProductRoute = location.startsWith(AppRoutes.productBase);
      if (isProductRoute && state.extra == null) return AppRoutes.home;

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.favorites,
        builder: (context, state) => const FavoritesScreen(),
      ),
      GoRoute(
        path: AppRoutes.productPattern,
        builder: (context, state) {
          final product = state.extra! as Product;
          return ProductDetailsScreen(product: product);
        },
      ),
    ],
  );
});
