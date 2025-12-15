import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:printing/printing.dart';
import '../../../../data/models/credit_model.dart';
import '../../../../core/utils/credit_pdf_generator.dart';
import '../../../../core/utils/app_logger.dart';

class CreditListItem extends StatelessWidget {
  final CreditModel credit;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const CreditListItem({
    super.key,
    required this.credit,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(symbol: 'Bs. ', decimalDigits: 2);
    final dateFormat = DateFormat('dd/MM/yyyy');

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Encabezado con código y botones
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.green[100],
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              credit.codeCredit ?? 'SIN CÓDIGO',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.green[900],
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: _getStateColor(credit.creditState),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              credit.creditState ?? 'PENDIENTE',
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        currencyFormat.format(credit.requestAmount),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
                // Botón Imprimir (VERDE)
                IconButton(
                  icon: const Icon(Icons.print, color: Colors.green),
                  onPressed: () => _printCreditPdf(context),
                  tooltip: 'Imprimir PDF',
                ),
                // Botón Editar (AZUL)
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  onPressed: onEdit,
                  tooltip: 'Editar',
                ),
                // Botón Eliminar (ROJO)
                // IconButton(
                //   icon: const Icon(Icons.delete, color: Colors.red),
                //   onPressed: onDelete,
                //   tooltip: 'Eliminar',
                // ),
              ],
            ),
            const Divider(height: 24),
            
            // Información del crédito
            _buildInfoSection(
              icon: Icons.credit_card,
              title: 'Información del Crédito',
              children: [
                _buildInfoRow('Cliente ID', credit.personId.toString()),
                if (credit.personGuaranteeId != null)
                  _buildInfoRow('Garante ID', credit.personGuaranteeId.toString()),
                _buildInfoRow('Especificación', credit.specificationCredit),
                _buildInfoRow('Plazo', '${credit.numberOfMonths} meses'),
                _buildInfoRow('Tasa de Interés', '${credit.interestRate}%'),
                if (credit.quotaAmountPay != null)
                  _buildInfoRow('Cuota', currencyFormat.format(credit.quotaAmountPay),),
                if (credit.numberOfQuotas != null)
                  _buildInfoRow('Número de Cuotas', credit.numberOfQuotas.toString()),
              ],
            ),
            
            const SizedBox(height: 12),
            
            // Fechas
            _buildInfoSection(
              icon: Icons.calendar_today,
              title: 'Fechas',
              children: [
                if (credit.requestDate != null)
                  _buildInfoRow(
                    'Fecha Solicitud',
                    dateFormat.format(credit.requestDate!),
                  ),
                if (credit.disbursementDate != null)
                  _buildInfoRow(
                    'Fecha Desembolso',
                    dateFormat.format(credit.disbursementDate!),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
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
            Icon(icon, size: 18, color: Colors.green),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.green,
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
            width: 140,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[700],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStateColor(String? state) {
    switch (state?.toUpperCase()) {
      case 'APROBADO':
        return Colors.green;
      case 'RECHAZADO':
        return Colors.red;
      case 'DESEMBOLSADO':
        return Colors.blue;
      case 'PAGADO':
        return Colors.purple;
      default:
        return Colors.orange;
    }
  }

  // Generar y compartir PDF del crédito
  Future<void> _printCreditPdf(BuildContext context) async {
    try {
      AppLogger.info('Iniciando generación de PDF de crédito', tag: 'CreditListItem');
      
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
                  Text('Generando PDF del crédito...'),
                ],
              ),
            ),
          ),
        ),
      );

      // Generar PDF
      final pdfBytes = await CreditPdfGenerator.generateCreditPdf(credit);
      
      // Cerrar indicador de carga
      if (context.mounted) {
        Navigator.pop(context);
      }

      // Mostrar vista previa y opciones para compartir
      if (context.mounted) {
        await Printing.layoutPdf(
          onLayout: (format) async => pdfBytes,
          name: 'Credito_${credit.codeCredit ?? credit.id}.pdf',
        );
      }

      AppLogger.success('PDF de crédito generado y mostrado', tag: 'CreditListItem');
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error al generar PDF de crédito',
        error: e,
        stackTrace: stackTrace,
        tag: 'CreditListItem',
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

}