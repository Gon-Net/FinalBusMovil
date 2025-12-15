import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/auth_models.dart';
import '../../core/constants/api_constants.dart';
import '../../core/auth/auth_manager.dart';

class AuthService {
  final AuthManager _authManager = AuthManager();

  /// Login automático con credenciales predeterminadas
  Future<LoginResponse> autoLogin() async {
    // Credenciales por defecto para login automático
    final loginRequest = LoginRequest(
      username: 'admin',
      password: 'admin123', // Cambia según tu backend
      email: 'admin@appfinanbus.com',
      fullName: 'Administrador del Sistema',
      role: 'Admin',
    );

    return await login(loginRequest);
  }

  /// Login con credenciales
  Future<LoginResponse> login(LoginRequest request) async {
    try {
      final url = Uri.parse('${ApiConstants.baseUrl}/auth/login');
      
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(request.toJson()),
      ).timeout(ApiConstants.connectionTimeout);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        final loginResponse = LoginResponse.fromJson(data);
        
        // Guardar sesión en el AuthManager
        _authManager.setSession(loginResponse);
        
        return loginResponse;
      } else {
        throw Exception('Error en el login: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      throw Exception('Error al intentar iniciar sesión: $e');
    }
  }

  /// Logout
  Future<void> logout() async {
    _authManager.clearSession();
  }

  /// Verificar si hay sesión activa
  bool isAuthenticated() {
    return _authManager.isSessionValid();
  }

  /// Obtener token actual
  String? getCurrentToken() {
    return _authManager.token;
  }
}