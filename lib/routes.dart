import 'package:flutter/material.dart';
import 'screens/loading_screen.dart';
import 'screens/login_screen.dart';
import 'screens/sign_up.dart';
import 'screens/main_home.dart';
import 'screens/search_screen.dart';
import 'screens/friends_screen_new.dart';
import 'screens/monument_screen.dart';
import 'screens/account_screen.dart';
import 'screens/my_trip_screen.dart';
import 'screens/date_screen.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/': (context) => const LoadingScreen(),
  '/login': (context) => const LoginScreen(),
  '/date': (context) => const DateScreen(),
  '/sign_up': (context) => const SignUpScreen(),
  '/search': (context) => const SearchScreen(),
  '/friends': (context) => const FriendsScreen(),
  '/home': (context) => const MainHomeScreen(),
  '/account': (context) => const AccountScreen(),
  '/trips': (context) => const MyTripsScreen(),

  // Correction ici : Extraction de l'argument pour MonumentScreen
  '/monument': (context) {
    final args = ModalRoute.of(context)!.settings.arguments;
    return MonumentScreen(activity: args as dynamic);
  },
};
