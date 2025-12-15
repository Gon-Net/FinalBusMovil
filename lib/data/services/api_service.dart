import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';
import '../../core/auth/auth_manager.dart';
import '../../core/utils/app_logger.dart';

class ApiService {
  final String baseUrl = ApiConstants.baseUrl;
  final AuthManager _authManager = AuthManager();
  
  // Headers con token JWT
  Map<String, String> get headers {

    final Map<String, String> defaultHeaders = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    // Agregar token Bearer si existe
    final bearerToken = _authManager.getBearerToken();
    if (bearerToken != null) {
      defaultHeaders['Authorization'] = bearerToken;
      AppLogger.debug('Token incluido en request: ${bearerToken.substring(0, 20)}...', tag: 'API');
    } else {
      AppLogger.warning('NO hay token - Request sin autorización', tag: 'API');
    }

    return defaultHeaders;
  }

  // GET
  Future<dynamic> get(String endpoint) async {
    final url = '$baseUrl$endpoint';
    AppLogger.apiRequest('GET', url);
    
    try {
      final response = await http
          .get(
            Uri.parse(url),
            headers: headers,
          )
          .timeout(
            ApiConstants.connectionTimeout,
            onTimeout: () {
              AppLogger.error('Timeout en GET $url', tag: 'API');
              throw Exception('Timeout: El servidor no respondió');
            },
          );

      AppLogger.apiResponse(response.statusCode, url);
      return _handleResponse(response);
    } catch (e, stackTrace) {
      AppLogger.error('Error en GET $url', error: e, stackTrace: stackTrace, tag: 'API');
      rethrow;
    }
  }

  // POST
  Future<dynamic> post(String endpoint, Map<String, dynamic> data) async {

    final url = '$baseUrl$endpoint';
    
    AppLogger.apiRequest('POST', url);
    
    try {
      final response = await http
          .post(
            Uri.parse(url),
            headers: headers,
            body: jsonEncode(data),
          )
          .timeout(
            ApiConstants.connectionTimeout,
            onTimeout: () {
              AppLogger.error('Timeout en POST $url', tag: 'API');
              throw Exception('Timeout: El servidor no respondió');
            },
          );

      AppLogger.apiResponse(response.statusCode, url);
      return _handleResponse(response);
    } catch (e, stackTrace) {
      AppLogger.error('Error en POST $url', error: e, stackTrace: stackTrace, tag: 'API');
      rethrow;
    }
  }

  // PUT
  Future<dynamic> put(String endpoint, Map<String, dynamic> data) async {
    final url = '$baseUrl$endpoint';
    AppLogger.apiRequest('PUT', url);
    
    try {
      final response = await http
          .put(
            Uri.parse(url),
            headers: headers,
            body: jsonEncode(data),
          )
          .timeout(
            ApiConstants.connectionTimeout,
            onTimeout: () {
              AppLogger.error('Timeout en PUT $url', tag: 'API');
              throw Exception('Timeout: El servidor no respondió');
            },
          );

      AppLogger.apiResponse(response.statusCode, url);
      return _handleResponse(response);
    } catch (e, stackTrace) {
      AppLogger.error('Error en PUT $url', error: e, stackTrace: stackTrace, tag: 'API');
      rethrow;
    }
  }

  // DELETE
  Future<dynamic> delete(String endpoint) async {
    final url = '$baseUrl$endpoint';
    AppLogger.apiRequest('DELETE', url);
    
    try {
      final response = await http
          .delete(
            Uri.parse(url),
            headers: headers,
          )
          .timeout(
            ApiConstants.connectionTimeout,
            onTimeout: () {
              AppLogger.error('Timeout en DELETE $url', tag: 'API');
              throw Exception('Timeout: El servidor no respondió');
            },
          );

      AppLogger.apiResponse(response.statusCode, url);
      return _handleResponse(response);
    } catch (e, stackTrace) {
      AppLogger.error('Error en DELETE $url', error: e, stackTrace: stackTrace, tag: 'API');
      rethrow;
    }
  }

  // Manejo de respuestas
  dynamic _handleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        if (response.body.isEmpty) return null;
        
        try {
          return jsonDecode(response.body);
        } catch (e) {
          AppLogger.error('Error decodificando JSON', error: e, tag: 'API');
          throw Exception('Error al decodificar JSON: $e');
        }
        
      case 204:
        return null;
        
      case 400:
        throw Exception('Solicitud incorrecta: ${response.body}');
        
      case 401:
        _authManager.clearSession();
        throw Exception('Sesión expirada. Por favor inicie sesión nuevamente.');
        
      case 403:
        throw Exception('Acceso prohibido');
        
      case 404:
        throw Exception('Recurso no encontrado');
        
      case 500:
        throw Exception('Error interno del servidor: ${response.body}');
        
      default:
        throw Exception('Error ${response.statusCode}: ${response.body}');
    }
  }
}