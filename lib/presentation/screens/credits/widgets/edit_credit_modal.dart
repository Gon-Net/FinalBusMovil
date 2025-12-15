import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../data/models/credit_model.dart';
import '../../../providers/credit_provider.dart';
import '../../../providers/typology_provider.dart';
import '../../../../core/utils/app_logger.dart';

class EditCreditModal extends StatefulWidget {
  final CreditModel credit;

  const EditCreditModal({
    super.key,
    required this.credit,
  });

  @override
  State<EditCreditModal> createState() => _EditCreditModalState();
}

class _EditCreditModalState extends State<EditCreditModal> {
  final _formKey = GlobalKey<FormState>();

  final _personIdController = TextEditingController();
  final _personGuaranteeIdController = TextEditingController();
  final _specificationController = TextEditingController();
  final _requestAmountController = TextEditingController();
  final _numberOfMonthsController = TextEditingController();
  final _interestRateController = TextEditingController();

  int _tCreditPurposeId = 1;
  int _tPayFrequencyId = 1;

  @override
  void initState() {
    super.initState();
    _loadExistingData();
  }

  void _loadExistingData() {
    _personIdController.text = widget.credit.personId.toString();
    _personGuaranteeIdController.text = widget.credit.personGuaranteeId?.toString() ?? '';
    _specificationController.text = widget.credit.specificationCredit;
    _requestAmountController.text = widget.credit.requestAmount.toString();
    _numberOfMonthsController.text = widget.credit.numberOfMonths.toString();
    _interestRateController.text = widget.credit.interestRate.toString();
    
    _tCreditPurposeId = widget.credit.tCreditPurposeId;
    _tPayFrequencyId = widget.credit.tPayFrequencyId;
  }

  @override
  void dispose() {
    _personIdController.dispose();
    _personGuaranteeIdController.dispose();
    _specificationController.dispose();
    _requestAmountController.dispose();
    _numberOfMonthsController.dispose();
    _interestRateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final typologyProvider = Provider.of<TypologyProvider>(context);

    if (!typologyProvider.isInitialized) {
      return Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.all(32),
        child: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Cargando catálogos...'),
          ],
        ),
      );
    }

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.orange[700],
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Editar Crédito',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),

          // Formulario
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // ID Cliente
                    TextFormField(
                      controller: _personIdController,
                      decoration: const InputDecoration(
                        labelText: 'ID del Cliente *',
                        prefixIcon: Icon(Icons.person),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) => value?.isEmpty ?? true ? 'Campo requerido' : null,
                    ),
                    const SizedBox(height: 16),

                    // ID Garante
                    TextFormField(
                      controller: _personGuaranteeIdController,
                      decoration: const InputDecoration(
                        labelText: 'ID del Garante',
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 16),

                    // Propósito del Crédito
                    DropdownButtonFormField<int>(
                      value: _tCreditPurposeId,
                      decoration: const InputDecoration(
                        labelText: 'Propósito del Crédito *',
                        prefixIcon: Icon(Icons.assignment),
                      ),
                      items: typologyProvider.creditPurposes.map((typology) {
                        return DropdownMenuItem(
                          value: typology.id,
                          child: Text(typology.description),
                        );
                      }).toList(),
                      onChanged: (value) => setState(() => _tCreditPurposeId = value!),
                    ),
                    const SizedBox(height: 16),

                    // Especificación
                    TextFormField(
                      controller: _specificationController,
                      decoration: const InputDecoration(
                        labelText: 'Especificación *',
                        prefixIcon: Icon(Icons.description),
                      ),
                      textCapitalization: TextCapitalization.sentences,
                      maxLines: 2,
                      validator: (value) => value?.isEmpty ?? true ? 'Campo requerido' : null,
                    ),
                    const SizedBox(height: 16),

                    // Monto Solicitado
                    TextFormField(
                      controller: _requestAmountController,
                      decoration: const InputDecoration(
                        labelText: 'Monto Solicitado *',
                        prefixIcon: Icon(Icons.attach_money),
                        prefixText: 'Bs. ',
                      ),
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      validator: (value) {
                        if (value?.isEmpty ?? true) return 'Campo requerido';
                        if (double.tryParse(value!) == null) return 'Monto inválido';
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Frecuencia de Pago
                    DropdownButtonFormField<int>(
                      value: _tPayFrequencyId,
                      decoration: const InputDecoration(
                        labelText: 'Frecuencia de Pago *',
                        prefixIcon: Icon(Icons.calendar_today),
                      ),
                      items: typologyProvider.payFrequencies.map((typology) {
                        return DropdownMenuItem(
                          value: typology.id,
                          child: Text(typology.description),
                        );
                      }).toList(),
                      onChanged: (value) => setState(() => _tPayFrequencyId = value!),
                    ),
                    const SizedBox(height: 16),

                    // Número de Meses
                    TextFormField(
                      controller: _numberOfMonthsController,
                      decoration: const InputDecoration(
                        labelText: 'Plazo (meses) *',
                        prefixIcon: Icon(Icons.date_range),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value?.isEmpty ?? true) return 'Campo requerido';
                        if (int.tryParse(value!) == null) return 'Valor inválido';
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Tasa de Interés
                    TextFormField(
                      controller: _interestRateController,
                      decoration: const InputDecoration(
                        labelText: 'Tasa de Interés (%) *',
                        prefixIcon: Icon(Icons.percent),
                      ),
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      validator: (value) {
                        if (value?.isEmpty ?? true) return 'Campo requerido';
                        if (double.tryParse(value!) == null) return 'Tasa inválida';
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),

                    // Botón Actualizar
                    ElevatedButton.icon(
                      onPressed: _updateCredit,
                      icon: const Icon(Icons.save),
                      label: const Text('Actualizar Crédito'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: const EdgeInsets.all(16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _updateCredit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    AppLogger.separator(title: 'ACTUALIZANDO CRÉDITO');

    final credit = CreditModel(
      id: widget.credit.id,
      personId: int.parse(_personIdController.text),
      personGuaranteeId: _personGuaranteeIdController.text.isNotEmpty
          ? int.parse(_personGuaranteeIdController.text)
          : null,
      tCreditPurposeId: _tCreditPurposeId,
      specificationCredit: _specificationController.text.trim(),
      requestAmount: double.parse(_requestAmountController.text),
      tPayFrequencyId: _tPayFrequencyId,
      numberOfMonths: int.parse(_numberOfMonthsController.text),
      interestRate: double.parse(_interestRateController.text),
      userRegister: 'admin',
    );

    final creditProvider = context.read<CreditProvider>();
    
    AppLogger.info('Enviando actualización al backend...', tag: 'EditCredit');
    
    final success = await creditProvider.updateCredit(credit);

    if (success && mounted) {
      AppLogger.success('Crédito actualizado exitosamente', tag: 'EditCredit');
      AppLogger.separator();
      
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✓ Crédito actualizado exitosamente'),
          backgroundColor: Colors.orange,
        ),
      );
    } else if (mounted) {
      AppLogger.error('Error al actualizar crédito', error: creditProvider.error, tag: 'EditCredit');
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${creditProvider.error}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}