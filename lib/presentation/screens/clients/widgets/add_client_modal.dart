import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../../data/models/person_model.dart';
import '../../../../data/models/person_activity_economic_model.dart';
import '../../../../data/models/person_reference_model.dart';
import '../../../providers/client_provider.dart';
import '../../../providers/typology_provider.dart';
import '../../../../core/utils/app_logger.dart';

class AddClientModal extends StatefulWidget {
  const AddClientModal({super.key});

  @override
  State<AddClientModal> createState() => _AddClientModalState();
}

class _AddClientModalState extends State<AddClientModal>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  // Keys para validación de formularios
  final _formKeyPerson = GlobalKey<FormState>();
  final _formKeyActivity = GlobalKey<FormState>();
  final _formKeyReference = GlobalKey<FormState>();

  // ==================== PANEL 1: DATOS PERSONALES ====================
  final _fullNameController = TextEditingController();
  final _documentNumberController = TextEditingController();
  final _documentComplementController = TextEditingController();
  final _birthDateController = TextEditingController();
  final _homeAddressController = TextEditingController();
  final _neighborhoodController = TextEditingController();
  final _cityController = TextEditingController();
  final _locationReferenceController = TextEditingController();
  final _phoneNumberController = TextEditingController();
  final _periodResidenceController = TextEditingController();
  
  DateTime? _selectedBirthDate;
  int _typeSexId = 1;
  int _typeMaritalStatusId = 1;
  int _typeHouseConditionId = 1;

  // ==================== PANEL 2: ACTIVIDAD ECONÓMICA ====================
  final _activityController = TextEditingController();
  final _operatingTimeController = TextEditingController();
  final _businessAddressController = TextEditingController();
  final _locationReferenceBusController = TextEditingController();
  final _zoneAddressController = TextEditingController();
  final _businessCityController = TextEditingController();
  
  int _tSectorId = 1;

  // ==================== PANEL 3: REFERENCIAS PERSONALES ====================
  final _fullNameReferenceController = TextEditingController();
  final _addressReferenceController = TextEditingController();
  final _phoneReferenceController = TextEditingController();
  
  int _tDescriptionReferenceId = 1;
  int _tRatingReferenceId = 1;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    // Panel 1
    _fullNameController.dispose();
    _documentNumberController.dispose();
    _documentComplementController.dispose();
    _birthDateController.dispose();
    _homeAddressController.dispose();
    _neighborhoodController.dispose();
    _cityController.dispose();
    _locationReferenceController.dispose();
    _phoneNumberController.dispose();
    _periodResidenceController.dispose();
    // Panel 2
    _activityController.dispose();
    _operatingTimeController.dispose();
    _businessAddressController.dispose();
    _locationReferenceBusController.dispose();
    _zoneAddressController.dispose();
    _businessCityController.dispose();
    // Panel 3
    _fullNameReferenceController.dispose();
    _addressReferenceController.dispose();
    _phoneReferenceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final typologyProvider = Provider.of<TypologyProvider>(context);

    // Verificar si las tipologías están cargadas
    if (!typologyProvider.isInitialized) {
      return Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            const Text('Cargando catálogos...'),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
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
          _buildHeader(),

          // Tabs
          _buildTabs(),

          // Tab Views
          Expanded(
            child: TabBarView(
              controller: _tabController,
              physics: const NeverScrollableScrollPhysics(), // Deshabilitar swipe
              children: [
                _buildPersonTab(typologyProvider),
                _buildActivityTab(typologyProvider),
                _buildReferenceTab(typologyProvider),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== HEADER ====================
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'Nuevo Cliente',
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
    );
  }

  // ==================== TABS ====================
  Widget _buildTabs() {
    return TabBar(
      controller: _tabController,
      labelColor: Theme.of(context).primaryColor,
      unselectedLabelColor: Colors.grey,
      indicatorColor: Theme.of(context).primaryColor,
      tabs: const [
        Tab(text: 'Datos Personales', icon: Icon(Icons.person, size: 20)),
        Tab(text: 'Actividad Económica', icon: Icon(Icons.work, size: 20)),
        Tab(text: 'Referencias', icon: Icon(Icons.contacts, size: 20)),
      ],
    );
  }

  // ==================== PANEL 1: DATOS PERSONALES ====================
  Widget _buildPersonTab(TypologyProvider typologyProvider) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKeyPerson,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Nombre completo
            TextFormField(
              controller: _fullNameController,
              decoration: const InputDecoration(
                labelText: 'Nombre Completo *',
                prefixIcon: Icon(Icons.person),
              ),
              textCapitalization: TextCapitalization.characters,
              validator: (value) => value?.isEmpty ?? true ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 16),

            // CI y Complemento
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: TextFormField(
                    controller: _documentNumberController,
                    decoration: const InputDecoration(
                      labelText: 'CI *',
                      prefixIcon: Icon(Icons.badge),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) => value?.isEmpty ?? true ? 'Campo requerido' : null,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 1,
                  child: TextFormField(
                    controller: _documentComplementController,
                    decoration: const InputDecoration(labelText: 'Comp.'),
                    textCapitalization: TextCapitalization.characters,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Fecha de nacimiento
            TextFormField(
              controller: _birthDateController,
              decoration: const InputDecoration(
                labelText: 'Fecha de Nacimiento',
                prefixIcon: Icon(Icons.calendar_today),
              ),
              readOnly: true,
              onTap: _selectBirthDate,
            ),
            const SizedBox(height: 16),

            // Sexo
            DropdownButtonFormField<int>(
              value: _typeSexId,
              decoration: const InputDecoration(
                labelText: 'Sexo *',
                prefixIcon: Icon(Icons.wc),
              ),
              items: const [
                DropdownMenuItem(value: 1, child: Text('Masculino')),
                DropdownMenuItem(value: 2, child: Text('Femenino')),
              ],
              onChanged: (value) => setState(() => _typeSexId = value!),
            ),
            const SizedBox(height: 16),

            // Estado Civil (desde tipologías)
            DropdownButtonFormField<int>(
              value: _typeMaritalStatusId,
              decoration: const InputDecoration(
                labelText: 'Estado Civil *',
                prefixIcon: Icon(Icons.favorite),
              ),
              items: typologyProvider.maritalStatuses.map((typology) {
                return DropdownMenuItem(
                  value: typology.id,
                  child: Text(typology.description),
                );
              }).toList(),
              onChanged: (value) => setState(() => _typeMaritalStatusId = value!),
            ),
            const SizedBox(height: 16),

            // Dirección
            TextFormField(
              controller: _homeAddressController,
              decoration: const InputDecoration(
                labelText: 'Dirección del Domicilio *',
                prefixIcon: Icon(Icons.home),
              ),
              textCapitalization: TextCapitalization.characters,
              validator: (value) => value?.isEmpty ?? true ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 16),

            // Zona/Barrio
            TextFormField(
              controller: _neighborhoodController,
              decoration: const InputDecoration(
                labelText: 'Zona/Barrio',
                prefixIcon: Icon(Icons.location_city),
              ),
              textCapitalization: TextCapitalization.characters,
            ),
            const SizedBox(height: 16),

            // Referencia ubicacion
            TextFormField(
              controller: _locationReferenceController,
              decoration: const InputDecoration(
                labelText: 'Referencia ubicación',
                prefixIcon: Icon(Icons.location_on),
              ),
              textCapitalization: TextCapitalization.characters,
              validator: (value) => value?.isEmpty ?? true ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 16),

            // Ciudad
            TextFormField(
              controller: _cityController,
              decoration: const InputDecoration(
                labelText: 'Ciudad *',
                prefixIcon: Icon(Icons.location_on),
              ),
              textCapitalization: TextCapitalization.characters,
              validator: (value) => value?.isEmpty ?? true ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 16),            

            // Teléfono
            TextFormField(
              controller: _phoneNumberController,
              decoration: const InputDecoration(
                labelText: 'Teléfono *',
                prefixIcon: Icon(Icons.phone),
              ),
              keyboardType: TextInputType.phone,
              validator: (value) => value?.isEmpty ?? true ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 16),

            // Condición de Vivienda (desde tipologías)
            DropdownButtonFormField<int>(
              value: _typeHouseConditionId,
              decoration: const InputDecoration(
                labelText: 'Condición de Vivienda *',
                prefixIcon: Icon(Icons.house),
              ),
              items: typologyProvider.houseConditions.map((typology) {
                return DropdownMenuItem(
                  value: typology.id,
                  child: Text(typology.description),
                );
              }).toList(),
              onChanged: (value) => setState(() => _typeHouseConditionId = value!),
            ),
            const SizedBox(height: 16),

            // Años de Residencia
            TextFormField(
              controller: _periodResidenceController,
              decoration: const InputDecoration(
                labelText: 'Tiempo de Residencia *',
                prefixIcon: Icon(Icons.access_time),
              ),
              keyboardType: TextInputType.number,
              validator: (value) => value?.isEmpty ?? true ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 24),

            // Botón Guardar y Continuar
            ElevatedButton.icon(
              onPressed: _saveAndContinueToActivity,
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Continuar'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== PANEL 2: ACTIVIDAD ECONÓMICA ====================
  Widget _buildActivityTab(TypologyProvider typologyProvider) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKeyActivity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              // Este Center widget es el que hace la magia
              child: const Text(
                'Información actividad económica del cliente',
                style: TextStyle(fontSize: 16, color: Colors.black),
              ),
            ),
            const SizedBox(height: 16),

            // Actividad
            TextFormField(
              controller: _activityController,
              decoration: const InputDecoration(
                labelText: 'Actividad/Negocio *',
                prefixIcon: Icon(Icons.work),
                helperText: 'Ej: VENTA DE ABARROTES',
              ),
              textCapitalization: TextCapitalization.characters,
              validator: (value) => value?.isEmpty ?? true ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 16),

            // Tiempo de Operación
            TextFormField(
              controller: _operatingTimeController,
              decoration: const InputDecoration(
                labelText: 'Tiempo de Operación (años) *',
                prefixIcon: Icon(Icons.access_time),
              ),
              keyboardType: TextInputType.number,
              validator: (value) => value?.isEmpty ?? true ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 16),

            // Sector (desde tipologías)
            DropdownButtonFormField<int>(
              value: _tSectorId,
              decoration: const InputDecoration(
                labelText: 'Sector Económico *',
                prefixIcon: Icon(Icons.business),
              ),
              items: typologyProvider.sectors.map((typology) {
                return DropdownMenuItem(
                  value: typology.id,
                  child: Text(typology.description),
                );
              }).toList(),
              onChanged: (value) => setState(() => _tSectorId = value!),
            ),
            const SizedBox(height: 16),

            // Dirección del Negocio
            TextFormField(
              controller: _businessAddressController,
              decoration: const InputDecoration(
                labelText: 'Dirección del Negocio *',
                prefixIcon: Icon(Icons.location_on),
              ),
              textCapitalization: TextCapitalization.characters,
              validator: (value) => value?.isEmpty ?? true ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 16),

            // Referencia ubicación del Negocio
            TextFormField(
              controller: _locationReferenceBusController,
              decoration: const InputDecoration(
                labelText: 'Referencia ubicación Negocio',
                prefixIcon: Icon(Icons.location_on),
              ),
              textCapitalization: TextCapitalization.characters,
              // validator: (value) => value?.isEmpty ?? true ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 16),

            // Zona ubicación del Negocio
            TextFormField(
              controller: _zoneAddressController,
              decoration: const InputDecoration(
                labelText: 'Zona / Barrio',
                prefixIcon: Icon(Icons.location_on),
              ),
              textCapitalization: TextCapitalization.characters,
              // validator: (value) => value?.isEmpty ?? true ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 16),

            // Ciudad del Negocio
            TextFormField(
              controller: _businessCityController,
              decoration: const InputDecoration(
                labelText: 'Ciudad *',
                prefixIcon: Icon(Icons.location_city),
              ),
              textCapitalization: TextCapitalization.characters,
              validator: (value) => value?.isEmpty ?? true ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 24),

            // Botones
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _tabController.animateTo(0),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Anterior'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _saveAndContinueToReferences,
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Continuar'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ==================== PANEL 3: REFERENCIAS PERSONALES ====================
  Widget _buildReferenceTab(TypologyProvider typologyProvider) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKeyReference,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              // Este Center widget es el que hace la magia
              child: const Text(
                'Referencias personales del cliente',
                style: TextStyle(fontSize: 16, color: Colors.black),
              ),
            ),
            const SizedBox(height: 16),

            // Tipo de Referencia (desde tipologías)
            DropdownButtonFormField<int>(
              value: _tDescriptionReferenceId,
              decoration: const InputDecoration(
                labelText: 'Tipo de Referencia *',
                prefixIcon: Icon(Icons.category),
              ),
              items: typologyProvider.descriptionReferences.map((typology) {
                return DropdownMenuItem(
                  value: typology.id,
                  child: Text(typology.description),
                );
              }).toList(),
              onChanged: (value) => setState(() => _tDescriptionReferenceId = value!),
            ),
            const SizedBox(height: 16),

            // Nombre de la Referencia
            TextFormField(
              controller: _fullNameReferenceController,
              decoration: const InputDecoration(
                labelText: 'Nombre Completo *',
                prefixIcon: Icon(Icons.person),
              ),
              textCapitalization: TextCapitalization.characters,
              validator: (value) => value?.isEmpty ?? true ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 16),

            // Dirección de la Referencia
            TextFormField(
              controller: _addressReferenceController,
              decoration: const InputDecoration(
                labelText: 'Dirección',
                prefixIcon: Icon(Icons.home),
              ),
              textCapitalization: TextCapitalization.characters,
            ),
            const SizedBox(height: 16),

            // Teléfono de la Referencia
            TextFormField(
              controller: _phoneReferenceController,
              decoration: const InputDecoration(
                labelText: 'Teléfono *',
                prefixIcon: Icon(Icons.phone),
              ),
              keyboardType: TextInputType.phone,
              validator: (value) => value?.isEmpty ?? true ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 16),

            // Tipo de Referencia (desde tipologías)
            DropdownButtonFormField<int>(
              value: _tRatingReferenceId,
              decoration: const InputDecoration(
                labelText: 'Calificación Referencia *',
                prefixIcon: Icon(Icons.category),
              ),
              items: typologyProvider.ratingReferences.map((typology) {
                return DropdownMenuItem(
                  value: typology.id,
                  child: Text(typology.description),
                );
              }).toList(),
              onChanged: (value) => setState(() => _tRatingReferenceId = value!),
            ),
            const SizedBox(height: 24),

            // Botones
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _tabController.animateTo(1),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Anterior'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _saveAllData,
                    icon: const Icon(Icons.save),
                    label: const Text('Guardar Todo'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // FUNCIONES DE GUARDADO SECUENCIAL

  /// PASO 1: Guardar datos personales y continuar
  void _saveAndContinueToActivity() {
    if (_formKeyPerson.currentState!.validate()) {
      AppLogger.success('Datos personales validados', tag: 'AddClient');
      _tabController.animateTo(1); //  Pasa a Panel 2 (índice 1 = Actividad Económica)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✓ Datos personales listos. Complete la actividad económica.'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  /// PASO 2: Validar actividad económica y continuar
  void _saveAndContinueToReferences() {
    if (_formKeyActivity.currentState!.validate()) {
      AppLogger.success('Actividad económica validada', tag: 'AddClient');
      _tabController.animateTo(2);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✓ Actividad económica lista. Complete las referencias.'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  /// PASO 3: Guardar todo en el backend
  Future<void> _saveAllData() async {

    // Validar todos los formularios
    // if (!_formKeyPerson.currentState!.validate()) {
    //   _tabController.animateTo(0);
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     const SnackBar(
    //       content: Text('Complete los datos personales'),
    //       backgroundColor: Colors.orange,
    //     ),
    //   );
    //   return;
    // }

    // if (!_formKeyActivity.currentState!.validate()) {
    //   _tabController.animateTo(1);
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     const SnackBar(
    //       content: Text('Complete la actividad económica'),
    //       backgroundColor: Colors.orange,
    //     ),
    //   );
    //   return;
    // }
    
    // Validar solo el formulario actual (Panel 3)
    if (!_formKeyReference.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Complete todos los campos requeridos'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    AppLogger.separator(title: 'GUARDANDO NUEVO CLIENTE');

    // Crear los modelos
    final person = PersonModel(
      fullName: _fullNameController.text.trim(),
      documentNumber: _documentNumberController.text.trim(),
      documentNumberComplement: _documentComplementController.text.trim(),
      documentNumberExpedition: '',
      birthDate: _selectedBirthDate,
      typeSexId: _typeSexId,
      typeMaritalStatusId: _typeMaritalStatusId,
      homeAddress: _homeAddressController.text.trim(),
      neighborhood: _neighborhoodController.text.trim(),
      city: _cityController.text.trim(),
      locationReference: _locationReferenceController.text.trim(),
      phoneNumber: _phoneNumberController.text.trim(),
      typeHouseConditionId: _typeHouseConditionId,
      periodResidence: int.parse(_periodResidenceController.text),
      userRegister: 'admin', // TODO: Obtener del usuario logueado
    );

    final activity = PersonActivityEconomicModel(
      personId: 0, // Se asignará después de crear la persona
      activity: _activityController.text.trim(),
      operatingTime: int.parse(_operatingTimeController.text),
      tSectorId: _tSectorId,
      businessAddress: _businessAddressController.text.trim(),
      locationReference: _locationReferenceBusController.text.trim(),
      zoneAddress: _zoneAddressController.text.trim(),
      city: _businessCityController.text.trim(),
      userRegister: 'admin',
    );

    final reference = PersonReferenceModel(
      personId: 0, // Se asignará después de crear la persona
      tDescriptionReferenceId: _tDescriptionReferenceId,
      fullNameReference: _fullNameReferenceController.text.trim(),
      addressReference: _addressReferenceController.text.trim().isNotEmpty
          ? _addressReferenceController.text.trim()
          : null,
      phoneNumberReference: _phoneReferenceController.text.trim(),
      tRatingReferenceId: _tRatingReferenceId,
      userRegister: 'admin',
    );

    // Guardar en el backend
    final clientProvider = context.read<ClientProvider>();
    
    AppLogger.info('Enviando datos al backend...', tag: 'AddClient');
    
    final success = await clientProvider.createClient(
      person: person,
      activity: activity,
      reference: reference,
    );

    if (success && mounted) {
      AppLogger.success('Cliente creado exitosamente', tag: 'AddClient');
      AppLogger.separator();
      
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✓ Cliente creado exitosamente'),
          backgroundColor: Colors.green,
        ),
      );
    } else if (mounted) {

      AppLogger.error('Error al crear cliente', error: clientProvider.error, tag: 'AddClient');
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${clientProvider.error}'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 5),
        ),
      );
    }
  }

  // FUNCIONES AUXILIARES

  /// Selector de fecha de nacimiento
  Future<void> _selectBirthDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 6570)), // 18 años
      firstDate: DateTime(1940),
      lastDate: DateTime.now(),
      helpText: 'Seleccione fecha de nacimiento',
    );
    
    if (picked != null) {
      setState(() {
        _selectedBirthDate = picked;
        _birthDateController.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }
}