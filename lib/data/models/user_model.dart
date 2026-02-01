class UserModel {
  final bool ok;
  final String token;
  final String userId;
  final String email;
  final String nombre;

  UserModel({
    required this.ok,
    required this.token,
    required this.userId,
    required this.email,
    required this.nombre,
  });

  // Factory para convertir el JSON del backend a una instancia de la clase
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      ok: json['ok'] ?? false,
      token: json['token'] ?? '',
      userId: json['user_id'] ?? '',
      email: json['email'] ?? '',
      nombre: json['nombre'] ?? '',
    );
  }
}