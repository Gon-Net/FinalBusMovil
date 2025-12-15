import 'package:flutter/material.dart';
import '../../../data/services/auth_service.dart';
import '../../../config/routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final AuthService _authService = AuthService();
  String _statusMessage = 'Iniciando...';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _performAutoLogin();
  }

  Future<void> _performAutoLogin() async {
    try {
      setState(() {
        _statusMessage = 'Autenticando...';
        _isLoading = true;
      });

      // Timeout de 5 segundos para el login
      await _authService.autoLogin().timeout(
        const Duration(seconds: 5),
        onTimeout: () {
          throw Exception('Tiempo de espera agotado. Verifica la conexión con el servidor.');
        },
      );

      if (!mounted) return;

      setState(() {
        _statusMessage = '¡Bienvenido!';
      });

      // Esperar medio segundo más
      await Future.delayed(const Duration(milliseconds: 500));

      // Navegar a la pantalla principal
      if (mounted) {
        Navigator.of(context).pushReplacementNamed(AppRoutes.home);
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _statusMessage = 'Error al autenticar';
        _isLoading = false;
      });

      // Mostrar error y permitir continuar
      _showErrorDialog(e.toString());
    }
  }

  void _showErrorDialog(String error) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.orange[700]),
            const SizedBox(width: 8),
            const Text('Advertencia'),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'No se pudo conectar con el servidor:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: Colors.red[200]!),
                ),
                child: Text(
                  error,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.red[900],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Verifica:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 8),
              _buildCheckItem('El backend está ejecutándose'),
              _buildCheckItem('La URL en api_constants.dart es correcta'),
              _buildCheckItem('Tu dispositivo puede acceder al servidor'),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.info_outline, size: 16, color: Colors.blue),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Puedes continuar sin autenticación para probar la interfaz.',
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(() {
                _isLoading = true;
              });
              _performAutoLogin(); // Reintentar
            },
            child: const Text('Reintentar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Ir a home sin autenticación
              Navigator.of(context).pushReplacementNamed(AppRoutes.home);
            },
            child: const Text('Continuar sin Auth'),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 16)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo o icono
            const Icon(
              Icons.account_balance_wallet,
              size: 120,
              color: Colors.white,
            ),
            const SizedBox(height: 32),
            
            // Título
            const Text(
              'FinanB',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            
            // Subtítulo
            const Text(
              'Sistema de Gestión Financiera',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 48),
            
            // Indicador de carga o botón
            if (_isLoading) ...[
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
              const SizedBox(height: 24),
              Text(
                _statusMessage,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ] else ...[
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushReplacementNamed(AppRoutes.home);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Theme.of(context).primaryColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                ),
                child: const Text('Ir al Inicio'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}