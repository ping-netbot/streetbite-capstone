import 'package:flutter/material.dart';

import '../../domain/entities/meal.dart';
import '../../presentation/screens/auth/login_screen.dart';
import '../../presentation/screens/auth/sign_up_screen.dart';
import '../../presentation/screens/cart/cart_screen.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/meal_details/meal_details_screen.dart';
import '../../presentation/screens/onboarding/onboarding_screen.dart';
import '../../presentation/screens/profile/profile_screen.dart';
import '../../presentation/screens/splash/splash_screen.dart';
import '../../presentation/screens/vendor_map/vendor_map_screen.dart';
import 'route_names.dart';

/// Central route table.
///
/// The selected meal travels to the details screen through the route
/// arguments, which is the navigation contract the assignment asks for.
class AppRouter {
  const AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.splash:
        return _page(const SplashScreen(), settings);
      case RouteNames.onboarding:
        return _page(const OnboardingScreen(), settings);
      case RouteNames.login:
        return _page(const LoginScreen(), settings);
      case RouteNames.signUp:
        return _page(const SignUpScreen(), settings);
      case RouteNames.home:
        return _page(const HomeScreen(), settings);
      case RouteNames.cart:
        return _page(const CartScreen(), settings);
      case RouteNames.vendorMap:
        return _page(const VendorMapScreen(), settings);
      case RouteNames.profile:
        return _page(const ProfileScreen(), settings);
      case RouteNames.mealDetails:
        final Object? arguments = settings.arguments;
        if (arguments is Meal) {
          return _page(MealDetailsScreen(meal: arguments), settings);
        }
        return _page(const HomeScreen(), settings);
      default:
        return _page(const HomeScreen(), settings);
    }
  }

  static MaterialPageRoute<dynamic> _page(
    Widget child,
    RouteSettings settings,
  ) {
    return MaterialPageRoute<dynamic>(
      builder: (_) => child,
      settings: settings,
    );
  }
}
