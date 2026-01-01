import 'package:flutter/material.dart';
import 'screens/loading_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/account.dart';
import 'screens/sign-in.dart';
import 'screens/main_home.dart';
import 'screens/search_screen.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/': (context) => const LoadingScreen(),
  '/login': (context) => const LoginScreen(),
  '/home': (context) => const HomeScreen(),
  '/account': (context) => const AccountScreen(),
  '/main-home': (context) => const MainHomeScreen(),
  '/sign-up': (context) => const SignUpScreen(),
  '/search': (context) => const SearchScreen(),
};
