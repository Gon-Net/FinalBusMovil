import 'dart:developer' as developer;

/// Logger centralizado para toda la aplicación
/// Uso: AppLogger.info('Mensaje'); AppLogger.error('Error', error);
class AppLogger {
  // Control global de logs - Cambiar a false en producción
  static const bool _enableLogs = true;
  
  // Colores ANSI para la terminal (opcional)
  static const String _reset = '\x1B[0m';
  static const String _red = '\x1B[31m';
  static const String _green = '\x1B[32m';
  static const String _yellow = '\x1B[33m';
  static const String _blue = '\x1B[34m';
  static const String _magenta = '\x1B[35m';

  /// Log de información general
  static void info(String message, {String? tag}) {
    if (!_enableLogs) return;
    
    final logTag = tag ?? 'AppLogger';
    print('$_blue[INFO]$_reset [$logTag] $message');
    
    developer.log(
      message,
      name: logTag,
      level: 800, // Info level
    );
  }

  /// Log de éxito
  static void success(String message, {String? tag}) {
    if (!_enableLogs) return;
    
    final logTag = tag ?? 'AppLogger';
    print('$_green[✓ SUCCESS]$_reset [$logTag] $message');
    
    developer.log(
      '✓ $message',
      name: logTag,
      level: 800,
    );
  }

  /// Log de advertencia
  static void warning(String message, {String? tag}) {
    if (!_enableLogs) return;
    
    final logTag = tag ?? 'AppLogger';
    print('$_yellow[⚠ WARNING]$_reset [$logTag] $message');
    
    developer.log(
      '⚠ $message',
      name: logTag,
      level: 900, // Warning level
    );
  }

  /// Log de error
  static void error(String message, {Object? error, StackTrace? stackTrace, String? tag}) {
    if (!_enableLogs) return;
    
    final logTag = tag ?? 'AppLogger';
    print('$_red[✗ ERROR]$_reset [$logTag] $message');
    
    if (error != null) {
      print('$_red  └─ Error: $error$_reset');
    }
    
    developer.log(
      '✗ $message',
      name: logTag,
      level: 1000, // Error level
      error: error,
      stackTrace: stackTrace,
    );
  }

  /// Log de debug (solo en desarrollo)
  static void debug(String message, {String? tag}) {
    if (!_enableLogs) return;
    
    final logTag = tag ?? 'AppLogger';
    print('$_magenta[DEBUG]$_reset [$logTag] $message');
    
    developer.log(
      message,
      name: logTag,
      level: 500, // Debug level
    );
  }

  /// Log de API Request
  static void apiRequest(String method, String url, {String? tag}) {
    if (!_enableLogs) return;
    
    print('$_blue[→ API REQUEST]$_reset [$method] $url');
    
    developer.log(
      '→ $method $url',
      name: tag ?? 'API',
      level: 800,
    );
  }

  /// Log de API Response
  static void apiResponse(int statusCode, String url, {String? tag}) {
    if (!_enableLogs) return;
    
    final color = statusCode >= 200 && statusCode < 300 ? _green : _red;
    print('$color[← API RESPONSE]$_reset [$statusCode] $url');
    
    developer.log(
      '← $statusCode $url',
      name: tag ?? 'API',
      level: statusCode >= 200 && statusCode < 300 ? 800 : 1000,
    );
  }

  /// Separador visual para secciones importantes
  static void separator({String? title}) {
    if (!_enableLogs) return;
    
    if (title != null) {
      print('\n$_magenta═══════════════════════════════════════════$_reset');
      print('$_magenta  $title$_reset');
      print('$_magenta═══════════════════════════════════════════$_reset\n');
    } else {
      print('$_magenta───────────────────────────────────────────$_reset');
    }
  }

  /// Mostrar objeto como JSON (útil para debug)
  static void json(dynamic object, {String? tag}) {
    if (!_enableLogs) return;
    
    final logTag = tag ?? 'AppLogger';
    print('$_magenta[JSON]$_reset [$logTag]');
    print(object.toString());
  }
}