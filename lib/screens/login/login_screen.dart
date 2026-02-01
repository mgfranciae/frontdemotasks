import 'package:flutter/material.dart';
import '../../core/utils/validators.dart';
import '../../data/services/auth_service.dart';
import '../register/register_screen.dart';
import '../tasks/task_principal_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Clave global para el formulario (necesaria para validaciones)
  final _formKey = GlobalKey<FormState>();
  
  // Controladores para capturar el texto
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  
  final _authService = AuthService();
  bool _isLoading = false;

  void _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      // Llamada al servicio
      final user = await _authService.login(
        _emailController.text,
        _passwordController.text,
      );

      setState(() => _isLoading = false);

      if (user != null && user.ok) {
        // Si es exitoso, enviamos a taskPrincipal pasando el token
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => TaskPrincipalScreen(token: user.token),
          ),
        );
      } else {
        // Error de credenciales
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Correo o contraseña incorrectos')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Iniciar Sesión")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Correo electrónico'),
                keyboardType: TextInputType.emailAddress,
                validator: Validators.validateEmail, // Usamos tu Regex
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(labelText: 'Contraseña'),
                obscureText: true,
                validator: (value) => (value == null || value.length < 6) 
                    ? 'Mínimo 6 caracteres' : null,
              ),
              const SizedBox(height: 30),
              
              _isLoading 
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _handleLogin,
                    child: const Text("iniciar sesion"),
                  ),
              
              const Spacer(), // Empuja lo siguiente al pie de la pantalla
              
              const Text("¿No tiene una cuenta?"),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (_) => const RegisterScreen())
                  );
                },
                child: const Text("registrarse"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}