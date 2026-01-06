import 'package:flutter/material.dart';
import 'screens/loading_screen.dart';
import 'screens/login_screen.dart';
import 'screens/cities_screen.dart';
import 'screens/sign_up.dart';
import 'screens/account_screen.dart';
import 'screens/main_home.dart';
import 'screens/search_screen.dart';
import 'screens/friends_screen_new.dart';
import 'screens/monument_screen.dart';
import 'screens/my_trip_screen.dart';
// On garde l'import au cas où, mais on ne l'utilise pas dans la Map ci-dessous
import 'screens/city_detail_screen.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/': (context) => const LoadingScreen(),
  '/login': (context) => const LoginScreen(),
  '/cities': (context) => const CitiesScreen(),
  '/sign_up': (context) => const SignUpScreen(),
  '/search': (context) => const SearchScreen(),
  '/friends': (context) => const FriendsScreen(),
  '/monument': (context) => const MonumentScreen(),
  '/home': (context) => const MainHomeScreen(),
  '/account': (context) => const AccountScreen(),
  '/trips': (context) => const MyTripsScreen(),
};
