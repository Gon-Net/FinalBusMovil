import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/widgets/custom_drawer.dart';
import '../../../config/routes/app_routes.dart';
import '../../../core/auth/auth_manager.dart';
import '../../../core/utils/app_logger.dart';
import '../clients/widgets/manual_login_dialog.dart';
import '../../providers/typology_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    AppLogger.info('HomeScreen iniciado', tag: 'HomeScreen');
    
    // Cargar tipologías al iniciar
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AppLogger.info('Solicitando carga de tipologías...', tag: 'HomeScreen');
      context.read<TypologyProvider>().loadAllTypologies();
    });
  }

  @override
  Widget build(BuildContext context) {
    final authManager = AuthManager();
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('FinanB - Inicio'),
        actions: [
          // Indicador de tipologías cargadas
          Consumer<TypologyProvider>(
            builder: (context, typologyProvider, _) {
              if (typologyProvider.isLoading) {
                return const Padding(
                  padding: EdgeInsets.only(right: 8),
                  child: Center(
                    child: SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    ),
                  ),
                );
              }
              
              if (typologyProvider.isInitialized) {
                return const Padding(
                  padding: EdgeInsets.only(right: 8),
                  child: Center(
                    child: Tooltip(
                      message: 'Catálogos cargados',
                      child: Icon(
                        Icons.check_circle,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                );
              }
              
              if (typologyProvider.error != null) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Center(
                    child: Tooltip(
                      message: 'Error al cargar catálogos',
                      child: Icon(
                        Icons.error,
                        color: Colors.orange[300],
                        size: 20,
                      ),
                    ),
                  ),
                );
              }
              
              return const SizedBox.shrink();
            },
          ),
          // Indicador de autenticación
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    authManager.isAuthenticated 
                        ? Icons.verified_user
                        : Icons.error_outline,
                    color: authManager.isAuthenticated 
                        ? Colors.white 
                        : Colors.orange,
                    size: 20,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    authManager.isAuthenticated ? 'Auth' : 'Sin Auth',
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      drawer: const CustomDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Banner de advertencia si no está autenticado
            if (!authManager.isAuthenticated)
              Card(
                color: Colors.orange[50],
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      Icon(Icons.warning_amber, color: Colors.orange[700]),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'No autenticado',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.orange[900],
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Algunas funciones pueden no estar disponibles',
                              style: TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () async {
                          await ManualLoginDialog.show(context);
                          if (context.mounted) {
                            setState(() {});
                          }
                        },
                        child: const Text('Autenticar'),
                      ),
                    ],
                  ),
                ),
              ),
            
            const SizedBox(height: 16),
            
            // Tarjeta de bienvenida
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    Icon(
                      Icons.account_balance_wallet,
                      size: 64,
                      color: Theme.of(context).primaryColor,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Bienvenido a FinanB',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      authManager.isAuthenticated
                          ? authManager.fullName
                          : 'Sistema de Gestión Financiera',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Opciones rápidas
            const Text(
              'Accesos Rápidos',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: [
                  _buildQuickAccessCard(
                    context,
                    icon: Icons.people,
                    title: 'Clientes',
                    subtitle: 'Gestionar clientes',
                    color: Colors.blue,
                    requiresAuth: true,
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.clients);
                    },
                  ),
                  _buildQuickAccessCard(
                    context,
                    icon: Icons.credit_card,
                    title: 'Créditos',
                    subtitle: 'Gestionar créditos',
                    color: Colors.green,
                    requiresAuth: true,
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.credits);
                    },
                  ),
                  _buildQuickAccessCard(
                    context,
                    icon: Icons.assessment,
                    title: 'Reportes',
                    subtitle: 'Ver reportes',
                    color: Colors.orange,
                    requiresAuth: true,
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Módulo en desarrollo')),
                      );
                    },
                  ),
                  _buildQuickAccessCard(
                    context,
                    icon: Icons.category,
                    title: 'Catálogos',
                    subtitle: 'Ver tipologías',
                    color: Colors.purple,
                    requiresAuth: false,
                    onTap: () {
                      _showTypologiesDialog(context);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAccessCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required bool requiresAuth,
    required VoidCallback onTap,
  }) {
    final authManager = AuthManager();
    final isLocked = requiresAuth && !authManager.isAuthenticated;
    
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: isLocked 
            ? () async {
                final result = await ManualLoginDialog.show(context);
                if (result && context.mounted) {
                  onTap();
                }
              }
            : onTap,
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    icon,
                    size: 48,
                    color: isLocked ? Colors.grey : color,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isLocked ? Colors.grey : null,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: isLocked ? Colors.grey : Colors.grey[600],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            if (isLocked)
              Positioned(
                top: 8,
                right: 8,
                child: Icon(
                  Icons.lock,
                  color: Colors.grey[400],
                  size: 20,
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showTypologiesDialog(BuildContext context) {
    AppLogger.info('Abriendo diálogo de catálogos', tag: 'HomeScreen');
    
    final typologyProvider = Provider.of<TypologyProvider>(context, listen: false);
    
    AppLogger.debug(
      'Estado: isInitialized=${typologyProvider.isInitialized}, isLoading=${typologyProvider.isLoading}, error=${typologyProvider.error}',
      tag: 'HomeScreen',
    );
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.category),
            SizedBox(width: 8),
            Text('Catálogos del Sistema'),
          ],
        ),
        content: Consumer<TypologyProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) {
              return const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Cargando catálogos...'),
                ],
              );
            }

            if (provider.error != null) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  Text('Error: ${provider.error}'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      provider.reloadAllTypologies();
                    },
                    child: const Text('Reintentar'),
                  ),
                ],
              );
            }

            if (!provider.isInitialized) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.info_outline, size: 48),
                  const SizedBox(height: 16),
                  const Text('Los catálogos aún no están cargados'),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      provider.loadAllTypologies();
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Cargar Ahora'),
                  ),
                ],
              );
            }

            final summary = provider.getSummary();
            final totalItems = summary.values.fold<int>(0, (sum, count) => sum + count);

            return SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total de elementos: $totalItems',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const Divider(height: 24),
                  _buildTypologyCount('Propósitos de Crédito', provider.creditPurposes.length),
                  _buildTypologyCount('Descripciones de Referencia', provider.descriptionReferences.length),
                  _buildTypologyCount('Condiciones de Vivienda', provider.houseConditions.length),
                  _buildTypologyCount('Estados Civiles', provider.maritalStatuses.length),
                  _buildTypologyCount('Frecuencias de Pago', provider.payFrequencies.length),
                  _buildTypologyCount('Calificaciones', provider.ratingReferences.length),
                  _buildTypologyCount('Sectores', provider.sectors.length),
                ],
              ),
            );
          },
        ),
        actions: [
          Consumer<TypologyProvider>(
            builder: (context, provider, _) {
              if (provider.isInitialized) {
                return TextButton.icon(
                  onPressed: () {
                    provider.reloadAllTypologies();
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Recargar'),
                );
              }
              return const SizedBox.shrink();
            },
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  Widget _buildTypologyCount(String name, int count) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(name)),
          Chip(
            label: Text('$count'),
            backgroundColor: count > 0 ? Colors.green[100] : Colors.red[100],
          ),
        ],
      ),
    );
  }
}