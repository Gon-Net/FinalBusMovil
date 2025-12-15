// Request de Login
class LoginRequest {
  final String username;
  final String password;
  final String email;
  final String fullName;
  final String role;

  LoginRequest({
    required this.username,
    required this.password,
    required this.email,
    required this.fullName,
    required this.role,
  });

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'password': password,
      'email': email,
      'fullName': fullName,
      'role': role,
    };
  }
}

// Response de Login
class LoginResponse {
  final String token;
  final String username;
  final String email;
  final String fullName;
  final String role;
  final DateTime expiresAt;

  LoginResponse({
    required this.token,
    required this.username,
    required this.email,
    required this.fullName,
    required this.role,
    required this.expiresAt,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json['token'] ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      fullName: json['fullName'] ?? '',
      role: json['role'] ?? '',
      expiresAt: json['expiresAt'] != null 
          ? DateTime.parse(json['expiresAt']) 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'username': username,
      'email': email,
      'fullName': fullName,
      'role': role,
      'expiresAt': expiresAt.toIso8601String(),
    };
  }

  // Verificar si el token está expirado
  bool get isExpired {
    return DateTime.now().isAfter(expiresAt);
  }

  // Verificar si el token es válido
  bool get isValid {
    return token.isNotEmpty && !isExpired;
  }
}