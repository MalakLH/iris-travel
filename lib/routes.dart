import 'package:flutter/material.dart';
import 'screens/loading_screen.dart';
import 'screens/login_screen.dart';
import 'screens/cities_screen.dart';
import 'screens/sign_up.dart';
import 'screens/account_screen.dart';
import 'screens/main_home.dart';
import 'screens/search_screen.dart';
import 'screens/friends_screen.dart';
import 'screens/monument_screen.dart';
import 'screens/my_trip_screen.dart';
import 'screens/rome_screen.dart';
import 'models/activity.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // 1. Initial Loading Screen
      case '/':
        return MaterialPageRoute(builder: (_) => const LoadingScreen());

      // 2. Authentication & Onboarding
      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case '/sign_up':
        return MaterialPageRoute(builder: (_) => const SignUpScreen());
      case '/cities':
        return MaterialPageRoute(builder: (_) => const CitiesScreen());

      // 3. Main Home and Core Navigation
      case '/home':
        return MaterialPageRoute(builder: (_) => const MainHomeScreen());
      case '/search':
        return MaterialPageRoute(builder: (_) => const SearchScreen());
      case '/friends':
        return MaterialPageRoute(builder: (_) => const FriendsScreenNew());
      case '/trips':
        return MaterialPageRoute(builder: (_) => const MyTripsScreen());
      case '/account':
        return MaterialPageRoute(builder: (_) => const AccountScreen());

      // 4. Specific Destinations (Static)
      case '/rome':
        return MaterialPageRoute(builder: (_) => const RomeScreen());

      // 5. DYNAMIC MONUMENT ROUTE (The "Suitcase" logic)
      case '/monument':
        // We check if arguments exist and are of type Activity
        if (settings.arguments is Activity) {
          final activity = settings.arguments as Activity;
          return MaterialPageRoute(
            builder: (_) => MonumentScreen(activity: activity),
          );
        }
        // Fallback if data is missing
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Error: Monument data not found')),
          ),
        );

      // Default fallback (Redirect to Home if route name is wrong)
      default:
        return MaterialPageRoute(builder: (_) => const MainHomeScreen());
    }
  }
}