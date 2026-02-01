class RegisterResponse {
  final bool ok;
  final String mensaje;
  final String userId;
  final String email;

  RegisterResponse({
    required this.ok,
    required this.mensaje,
    required this.userId,
    required this.email,
  });

  // Factory para transformar el JSON del backend en una instancia de la clase
  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    return RegisterResponse(
      ok: json['ok'] ?? false,
      mensaje: json['mensaje'] ?? '',
      userId: json['user_id'] ?? '',
      email: json['email'] ?? '',
    );
  }
}