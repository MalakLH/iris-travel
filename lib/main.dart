
import 'package:flutter/material.dart';
import 'routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Iris Travel',
      debugShowCheckedModeBanner: false,
      initialRoute: '/main-home',
      routes: appRoutes,
    );
  }
}
