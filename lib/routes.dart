import 'package:flutter/material.dart';
import 'screens/loading_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/friends_screen_new.dart';
import 'screens/monument_screen.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/': (context) => const LoadingScreen(),
  '/login': (context) => const LoginScreen(),
  '/home': (context) => const HomeScreen(),
  '/search': (context) => const SearchScreen(),
  '/friends': (context) => const FriendsScreenNew(),
  '/monument': (context) => const MonumentScreen(),
};
