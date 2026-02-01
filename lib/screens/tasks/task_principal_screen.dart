import 'package:flutter/material.dart';

class TaskPrincipalScreen extends StatefulWidget {
  final String token; // El token es obligatorio para acceder

  const TaskPrincipalScreen({super.key, required this.token});

  @override
  State<TaskPrincipalScreen> createState() => _TaskPrincipalScreenState();
}

class _TaskPrincipalScreenState extends State<TaskPrincipalScreen> {
  
  @override
  void initState() {
    super.initState();
    // Aquí es donde realizarías el GET inicial usando el widget.token
    _fetchTasks();
  }

  void _fetchTasks() {
    // Lógica didáctica: imprimir token para verificar que llegó
    print('Cargando tareas con token: ${widget.token}');
  }

  @override
  Widget build(BuildContext context) {
    // Verificación de seguridad básica (Principio de Protección)
    if (widget.token.isEmpty) {
      return const Scaffold(
        body: Center(child: Text("Acceso Denegado: No hay token")),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Gestor de Tareas"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
          )
        ],
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.task_alt, size: 80, color: Colors.green),
              SizedBox(height: 20),
              Text(
                "Aca deberia empezar el Gestor de tareas",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }
}