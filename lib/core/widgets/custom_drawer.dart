import 'package:flutter/material.dart';
import '../../config/routes/app_routes.dart';
import '../../core/auth/auth_manager.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final authManager = AuthManager();
    
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Icon(
                  Icons.account_balance_wallet,
                  size: 40,
                  color: Colors.white,
                ),
                const SizedBox(height: 16),
                const Text(
                  'FinanBus',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  authManager.isAuthenticated 
                      ? 'Bienvenido: ${authManager.fullName}'
                      : 'No autenticado',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                if (authManager.isAuthenticated)
                  Text(
                    ' Rol: ${authManager.role}',
                    style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Inicio'),
            onTap: () {
              Navigator.pushReplacementNamed(context, AppRoutes.home);
            },
          ),
          ListTile(
            leading: const Icon(Icons.people),
            title: const Text('Gestión Clientes'),
            onTap: () {
              Navigator.pushReplacementNamed(context, AppRoutes.clients);
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.credit_card),
            title: const Text('Gestión Créditos'),
            onTap: () {
              Navigator.pushReplacementNamed(context, AppRoutes.credits);
            },
          ),
          ListTile(
            leading: const Icon(Icons.assessment),
            title: const Text('Reportes'),
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Módulo en desarrollo')),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Configuración'),
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Módulo en desarrollo')),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Estado de Sesión'),
            trailing: Icon(
              authManager.isAuthenticated ? Icons.check_circle : Icons.error,
              color: authManager.isAuthenticated ? Colors.green : Colors.red,
            ),
            onTap: () {
              Navigator.pop(context);
              _showSessionInfo(context, authManager);
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Cerrar Sesión'),
            onTap: () {
              Navigator.pop(context);
              _showLogoutConfirmation(context);
            },
          ),
        ],
      ),
    );
  }

  void _showSessionInfo(BuildContext context, AuthManager authManager) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Información de Sesión'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoRow('Usuario:', authManager.username),
            _buildInfoRow('Nombre:', authManager.fullName),
            _buildInfoRow('Rol:', authManager.role),
            _buildInfoRow(
              'Estado:', 
              authManager.isAuthenticated ? 'Autenticado ✓' : 'No autenticado ✗'
            ),
            if (authManager.currentUser != null)
              _buildInfoRow(
                'Token expira:', 
                authManager.currentUser!.expiresAt.toString().substring(0, 19)
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cerrar Sesión'),
        content: const Text('¿Está seguro de que desea cerrar sesión?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              AuthManager().clearSession();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Sesión cerrada. Reinicie la app para volver a autenticarse.'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Cerrar Sesión'),
          ),
        ],
      ),
    );
  }
}