import 'package:flutter/material.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/login/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Clean Code Auth',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true, // Para un look más moderno
      ),
      // Definimos la pantalla inicial
      home: const SplashScreen(),
      // Definimos rutas nombradas para facilitar la navegación desde cualquier punto
      routes: {
        '/login': (context) => const LoginScreen(),
      },
    );
  }
}