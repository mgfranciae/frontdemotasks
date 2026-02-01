class ApiConstants {
  // Si usas emulador de Android, usa 'http://10.0.2.2:8000'
  // Si usas iOS o Web, usa 'http://localhost:8000'
  static const String baseUrl = 'http://192.168.10.200:8002';

  static const String loginEndpoint = '$baseUrl/api/auth/login';
  static const String registerEndpoint = '$baseUrl/api/auth/register';
  static const String tasksEndpoint =
      '$baseUrl/api/tasks'; // Para el GET futuro
}
