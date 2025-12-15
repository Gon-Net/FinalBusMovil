import '../../data/models/auth_models.dart';

/// Gestor de Autenticación - Singleton en memoria
/// Esta clase mantiene la sesión activa durante la ejecución de la app
/// sin depender de shared_preferences u otros paquetes externos
class AuthManager {
  // Singleton instance
  static final AuthManager _instance = AuthManager._internal();
  
  factory AuthManager() {
    return _instance;
  }
  
  AuthManager._internal();

  // Estado de autenticación
  LoginResponse? _currentUser;
  String? _token;

  // Getters
  bool get isAuthenticated => _token != null && _currentUser != null && !_currentUser!.isExpired;
  String? get token => _token;
  LoginResponse? get currentUser => _currentUser;
  String get username => _currentUser?.username ?? 'Invitado';
  String get fullName => _currentUser?.fullName ?? 'Usuario';
  String get role => _currentUser?.role ?? 'Guest';

  /// Guardar sesión del usuario
  void setSession(LoginResponse loginResponse) {
    _currentUser = loginResponse;
    _token = loginResponse.token;
  }

  /// Limpiar sesión (logout)
  void clearSession() {
    _currentUser = null;
    _token = null;
  }

  /// Verificar si la sesión está activa y válida
  bool isSessionValid() {
    if (_currentUser == null || _token == null) {
      return false;
    }
    
    // Verificar si el token no está expirado
    if (_currentUser!.isExpired) {
      clearSession();
      return false;
    }
    
    return true;
  }

  /// Obtener el token Bearer formateado para headers
  String? getBearerToken() {
    if (isSessionValid()) {
      return 'Bearer $_token';
    }
    return null;
  }
}