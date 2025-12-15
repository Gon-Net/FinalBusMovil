import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:intl/intl.dart';
import '../../data/models/person_info_model.dart';
import 'app_logger.dart';

class PdfGenerator {
  /// Generar PDF de información del cliente
  static Future<Uint8List> generateClientPdf(PersonInfoModel personInfo) async {
    AppLogger.info('Generando PDF para cliente ${personInfo.person.fullName}', tag: 'PDF');

    final pdf = pw.Document();
    final person = personInfo.person;
    final activity = personInfo.personActivityEconomic;
    final reference = personInfo.personReference;

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.letter,
        margin: const pw.EdgeInsets.all(40),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Encabezado
              _buildHeader(),
              pw.SizedBox(height: 20),
              
              // Información Personal
              _buildSection(
                title: 'DATOS PERSONALES',
                children: [
                  _buildRow('Nombre Completo', person.fullName),
                  _buildRow('CI', '${person.documentNumber}${person.documentNumberComplement ?? ''}'),
                  if (person.birthDate != null)
                    _buildRow('Fecha de Nacimiento', DateFormat('dd/MM/yyyy').format(person.birthDate!)),
                  _buildRow('Teléfono', person.phoneNumber),
                  _buildRow('Dirección', person.homeAddress),
                  if (person.neighborhood != null && person.neighborhood!.isNotEmpty)
                    _buildRow('Zona/Barrio', person.neighborhood!),
                  _buildRow('Ciudad', person.city),
                  _buildRow('Años de Residencia', '${person.periodResidence} años'),
                ],
              ),
              
              pw.SizedBox(height: 15),
              
              // Actividad Económica
              if (activity != null)
                _buildSection(
                  title: 'ACTIVIDAD ECONÓMICA',
                  children: [
                    _buildRow('Actividad', activity.activity),
                    _buildRow('Tiempo de Operación', '${activity.operatingTime} años'),
                    _buildRow('Dirección del Negocio', activity.businessAddress),
                    _buildRow('Ciudad', activity.city),
                  ],
                ),
              
              pw.SizedBox(height: 15),
              
              // Referencia Personal
              if (reference != null)
                _buildSection(
                  title: 'REFERENCIA PERSONAL',
                  children: [
                    _buildRow('Nombre', reference.fullNameReference),
                    _buildRow('Teléfono', reference.phoneNumberReference),
                    if (reference.addressReference != null && reference.addressReference!.isNotEmpty)
                      _buildRow('Dirección', reference.addressReference!),
                  ],
                ),
              
              pw.Spacer(),
              
              // Pie de página
              _buildFooter(),
            ],
          );
        },
      ),
    );

    AppLogger.success('PDF generado exitosamente', tag: 'PDF');
    return pdf.save();
  }

  /// Encabezado del PDF
  static pw.Widget _buildHeader() {
    return pw.Container(
      padding: const pw.EdgeInsets.all(15),
      decoration: pw.BoxDecoration(
        color: PdfColors.blue700,
        borderRadius: pw.BorderRadius.circular(8),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'FinanB',
            style: pw.TextStyle(
              fontSize: 24,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.white,
            ),
          ),
          pw.SizedBox(height: 5),
          pw.Text(
            'Sistema de Gestión Financiera',
            style: const pw.TextStyle(
              fontSize: 12,
              color: PdfColors.white,
            ),
          ),
          pw.SizedBox(height: 5),
          pw.Text(
            'Información del Cliente',
            style: const pw.TextStyle(
              fontSize: 10,
              color: PdfColors.white,
            ),
          ),
        ],
      ),
    );
  }

  /// Sección con título
  static pw.Widget _buildSection({
    required String title,
    required List<pw.Widget> children,
  }) {
    return pw.Container(
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey300),
        borderRadius: pw.BorderRadius.circular(5),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            width: double.infinity,
            padding: const pw.EdgeInsets.all(8),
            decoration: const pw.BoxDecoration(
              color: PdfColors.grey200,
              borderRadius: pw.BorderRadius.only(
                topLeft: pw.Radius.circular(5),
                topRight: pw.Radius.circular(5),
              ),
            ),
            child: pw.Text(
              title,
              style: pw.TextStyle(
                fontSize: 12,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.blue900,
              ),
            ),
          ),
          pw.Padding(
            padding: const pw.EdgeInsets.all(10),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }

  /// Fila de información
  static pw.Widget _buildRow(String label, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 5),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(
            width: 150,
            child: pw.Text(
              '$label:',
              style: pw.TextStyle(
                fontSize: 10,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),
          pw.Expanded(
            child: pw.Text(
              value,
              style: const pw.TextStyle(
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Pie de página
  static pw.Widget _buildFooter() {
    return pw.Container(
      padding: const pw.EdgeInsets.only(top: 10),
      decoration: const pw.BoxDecoration(
        border: pw.Border(
          top: pw.BorderSide(color: PdfColors.grey400),
        ),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'Fecha de generación: ${DateFormat('dd/MM/yyyy HH:mm').format(DateTime.now())}',
            style: const pw.TextStyle(
              fontSize: 8,
              color: PdfColors.grey700,
            ),
          ),
          pw.SizedBox(height: 3),
          pw.Text(
            'Documento generado por FinanB - Sistema de Gestión Financiera',
            style: const pw.TextStyle(
              fontSize: 8,
              color: PdfColors.grey700,
            ),
          ),
        ],
      ),
    );
  }
}