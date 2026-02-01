import 'package:flutter/material.dart';
import '../login/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // 1. Configuramos el controlador (duración de 2 segundos para que sea "rápido" pero visible)
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // 2. Definimos la animación de 0.0 a 1.0 (que representará 0% a 100%)
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller)
      ..addListener(() {
        setState(() {}); // Redibuja la barra en cada cambio de valor
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          // 3. Al terminar, navegamos a la pantalla de Login
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const LoginScreen()),
          );
        }
      });

    _controller.forward(); // Inicia la animación
  }

  @override
  void dispose() {
    _controller.dispose(); // Limpiamos el controlador para evitar fugas de memoria
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Imagen central (puedes usar un Placeholder o un Icon mientras pones tu imagen)
              const FlutterLogo(size: 100), 
              const SizedBox(height: 50),
              
              // Texto de porcentaje
              Text(
                '${(_animation.value * 100).toInt()}%',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              
              // Barra de progreso
              LinearProgressIndicator(
                value: _animation.value,
                backgroundColor: Colors.grey[300],
                color: Colors.blue,
                minHeight: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }
}