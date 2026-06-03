import 'package:flutter/material.dart';
import 'package:cvi/screens/splash_screen.dart'; // Agregada
import 'package:cvi/screens/login_screen.dart';
import 'package:cvi/screens/register_screen.dart';
import 'package:cvi/screens/config_viaje_screen.dart';
import 'package:cvi/screens/recomendaciones_screen.dart';
import 'package:cvi/screens/detalle_lugar_screen.dart'; // Agregada
import 'package:cvi/screens/favoritos_screen.dart'; // Agregada

void main() {
  runApp(const CartagenaInteligenteApp());
}

class CartagenaInteligenteApp extends StatelessWidget {
  const CartagenaInteligenteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cartagena Viaja Inteligente',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF1A6B9A),
        scaffoldBackgroundColor: const Color(0xFFF0F8FF),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A6B9A)),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1A6B9A),
          foregroundColor: Colors.white,
        ),
      ),
      // Cambiamos el inicio al 'Splash' para la experiencia móvil real
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/config': (context) => const ConfigViajeScreen(),
        '/recomendaciones': (context) => const RecomendacionesScreen(),
        '/detalle': (context) => const DetalleLugarScreen(),
        '/favoritos': (context) => const FavoritosScreen(),
      },
    );
  }
}