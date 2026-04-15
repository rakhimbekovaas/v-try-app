import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:my_app/screens/body_setup_screen.dart';
import 'package:my_app/screens/welcome_screen.dart';
import 'package:my_app/screens/login_screen.dart';
import 'package:my_app/screens/home_screen.dart';
import 'package:my_app/screens/registration_screen.dart';
import 'package:my_app/screens/catalog_screen.dart';
import 'package:my_app/screens/profile_screen.dart';
import 'package:my_app/screens/favorites_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyB49ftN1EBV7RsEhGfJ1dz0DanPhktU1BY",
      authDomain: "very-d6a11.firebaseapp.com",
      databaseURL:
          "https://very-d6a11-default-rtdb.asia-southeast1.firebasedatabase.app",
      projectId: "very-d6a11",
      storageBucket: "very-d6a11.firebasestorage.app",
      messagingSenderId: "127763969779",
      appId: "1:127763969779:web:2ba0fe2bdc5a73425d6986",
      measurementId: "G-C4YZJ0JB5R",
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'V-Try App',
      theme: ThemeData(
        useMaterial3: true,
        // Твой основной фиолетовый цвет
        colorSchemeSeed: const Color(0xff8B5CF6),
      ),
      // Устанавливаем Welcome как первый экран
      initialRoute: '/',
      routes: {
        // Изменили '/welcome' на '/' для удобства навигации при выходе
        '/': (context) => const WelcomeScreen(),
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/catalog': (context) => const CatalogScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/register': (context) => const RegistrationScreen(),
        '/favorites': (context) => const FavoritesScreen(),
        '/body-setup': (context) => BodySetupScreen(),
      },
    );
  }
}
