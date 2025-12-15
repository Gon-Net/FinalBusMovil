import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/typology_provider.dart';

/// Widget para cargar tipologías al iniciar la app
/// Usar en HomeScreen o en un Wrapper
class TypologyLoaderWidget extends StatefulWidget {
  final Widget child;
  
  const TypologyLoaderWidget({
    super.key,
    required this.child,
  });

  @override
  State<TypologyLoaderWidget> createState() => _TypologyLoaderWidgetState();
}

class _TypologyLoaderWidgetState extends State<TypologyLoaderWidget> {
  @override
  void initState() {
    super.initState();
    // Cargar tipologías al iniciar
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TypologyProvider>().loadAllTypologies();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TypologyProvider>(
      builder: (context, provider, child) {
        // Mostrar indicador de carga si aún no están cargadas
        if (provider.isLoading && !provider.isInitialized) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 16),
                  const Text('Cargando catálogos...'),
                  const SizedBox(height: 8),
                  Text(
                    'Esto puede tardar unos segundos',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        // Mostrar error si falló la carga
        if (provider.error != null && !provider.isInitialized) {
          return Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Error al cargar catálogos',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      provider.error ?? '',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: () {
                        provider.clearError();
                        provider.loadAllTypologies();
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reintentar'),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        // Mostrar el contenido cuando todo esté listo
        return widget.child;
      },
    );
  }
}

/// Ejemplo de cómo mostrar las tipologías en un dropdown
class TypologyDropdown extends StatelessWidget {
  final String label;
  final List<dynamic> items;
  final dynamic value;
  final Function(dynamic) onChanged;
  final String Function(dynamic)? itemLabel;

  const TypologyDropdown({
    super.key,
    required this.label,
    required this.items,
    required this.value,
    required this.onChanged,
    this.itemLabel,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      items: items.map((item) {
        final displayText = itemLabel != null 
            ? itemLabel!(item)
            : item.toString();
        
        return DropdownMenuItem(
          value: item,
          child: Text(displayText),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}