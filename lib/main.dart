import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'firebase_options.dart';
import 'package:iris_travel/routes.dart'; // Import unique pour les routes

// Gestionnaire de messages en arrière-plan (Background)
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print("Handling a background message: ${message.messageId}");
}

void main() async {
  // 1. Initialisation des bindings Flutter
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Initialisation Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // 3. Configuration Firebase Messaging
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  // Demande de permission pour les notifications (iOS/Web/Android 13+)
  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    badge: true,
    sound: true,
  );
  print('User granted permission: ${settings.authorizationStatus}');

  // Enregistrement du gestionnaire de fond
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // 4. Récupération du Token FCM (pour envoyer des notifications ciblées)
  try {
    String? token = await messaging.getToken(
      vapidKey:
          "BC3bG7ykQ1A57dGGn_w0bH5BXWHZiZm_YeKlGVdL8lndYJIirELsC79ifJbtq_79B4NdZ7DB2cDa_v-120LFFRE",
    );
    print("FCM Registration Token: $token");
  } catch (e) {
    print("Error getting token: $e");
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Iris Travel',
      debugShowCheckedModeBanner: false,

      // Point d'entrée de l'application
      initialRoute: '/login',

      // Utilisation du Map de routes défini dans routes.dart
      routes: appRoutes,

      // Thème global (Optionnel - pour correspondre à ton design Figma)
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF112130),
      ),
    );
  }
}
