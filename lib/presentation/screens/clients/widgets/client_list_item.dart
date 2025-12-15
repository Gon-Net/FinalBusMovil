import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:printing/printing.dart';
import '../../../../data/models/person_info_model.dart';
import '../../../../core/utils/pdf_generator.dart';
import '../../../../core/utils/app_logger.dart';

class ClientListItem extends StatelessWidget {
  final PersonInfoModel personInfo;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ClientListItem({
    super.key,
    required this.personInfo,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final person = personInfo.person;
    final activity = personInfo.personActivityEconomic;
    final reference = personInfo.personReference;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Encabezado con nombre y botones
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        person.fullName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'CI: ${person.documentNumber}',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  onPressed: onEdit,
                  tooltip: 'Editar',
                ),
                // IconButton(
                //   icon: const Icon(Icons.delete, color: Colors.red),
                //   onPressed: onDelete,
                //   tooltip: 'Eliminar',
                // ),
                IconButton(
                  icon: const Icon(Icons.print, color: Colors.green),
                  onPressed: () => _printClientPdf(context),
                  tooltip: 'Imprimir PDF',
                ),
              ],
            ),
            const Divider(height: 24),
            
            // Información personal
            _buildInfoSection(
              icon: Icons.person,
              title: 'Información Personal',
              children: [
                _buildInfoRow('Teléfono', person.phoneNumber),
                _buildInfoRow('Dirección', person.homeAddress),
                _buildInfoRow('Ciudad', person.city),
                if (person.birthDate != null)
                  _buildInfoRow(
                    'Fecha Nacimiento',
                    DateFormat('dd/MM/yyyy').format(person.birthDate!),
                  ),
              ],
            ),
            
            // Actividad económica
            if (activity != null) ...[
              const SizedBox(height: 16),
              _buildInfoSection(
                icon: Icons.work,
                title: 'Actividad Económica',
                children: [
                  _buildInfoRow('Actividad', activity.activity),
                  _buildInfoRow(
                    'Tiempo Operación',
                    '${activity.operatingTime} años',
                  ),
                  _buildInfoRow('Dirección Negocio', activity.businessAddress),
                  _buildInfoRow('Ciudad', activity.city),
                ],
              ),
            ],
            
            // Referencia personal
            if (reference != null) ...[
              const SizedBox(height: 16),
              _buildInfoSection(
                icon: Icons.contacts,
                title: 'Referencia Personal',
                children: [
                  _buildInfoRow('Nombre', reference.fullNameReference),
                  _buildInfoRow('Teléfono', reference.phoneNumberReference),
                  if (reference.addressReference != null)
                    _buildInfoRow('Dirección', reference.addressReference!),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Generar y compartir PDF
  Future<void> _printClientPdf(BuildContext context) async {
    try {
      AppLogger.info('Iniciando generación de PDF', tag: 'ClientListItem');
      
      // Mostrar indicador de carga
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(
          child: Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Generando PDF...'),
                ],
              ),
            ),
          ),
        ),
      );

      // Generar PDF
      final pdfBytes = await PdfGenerator.generateClientPdf(personInfo);
      
      // Cerrar indicador de carga
      if (context.mounted) {
        Navigator.pop(context);
      }

      // Mostrar vista previa y opciones para compartir
      if (context.mounted) {
        await Printing.layoutPdf(
          onLayout: (format) async => pdfBytes,
          name: 'Cliente_${personInfo.person.documentNumber}.pdf',
        );
      }

      AppLogger.success('PDF generado y mostrado', tag: 'ClientListItem');
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error al generar PDF',
        error: e,
        stackTrace: stackTrace,
        tag: 'ClientListItem',
      );

      // Cerrar indicador si está abierto
      if (context.mounted) {
        Navigator.pop(context);
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al generar PDF: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Widget _buildInfoSection({
    required IconData icon,
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: Colors.blue),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...children,
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[700],
              ),
            ),
          ),
        ],
      ),
    );
  }
}