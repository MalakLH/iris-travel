import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // 1. Import this generated file
import 'routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Add the options parameter here
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Iris Travel',
      debugShowCheckedModeBanner: false,
      // 3. Tip: Usually you want to start at '/login'
      // unless you are checking if the user is already signed in.
      initialRoute: '/',
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
