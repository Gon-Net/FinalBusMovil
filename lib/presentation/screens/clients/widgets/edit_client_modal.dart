import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../../data/models/person_info_model.dart';
import '../../../../data/models/person_model.dart';
import '../../../../data/models/person_activity_economic_model.dart';
import '../../../../data/models/person_reference_model.dart';
import '../../../providers/client_provider.dart';
import '../../../providers/typology_provider.dart';
import '../../../../core/utils/app_logger.dart';

class EditClientModal extends StatefulWidget {
  final PersonInfoModel personInfo;

  const EditClientModal({
    super.key,
    required this.personInfo,
  });

  @override
  State<EditClientModal> createState() => _EditClientModalState();
}

class _EditClientModalState extends State<EditClientModal>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  final _formKeyPerson = GlobalKey<FormState>();
  final _formKeyActivity = GlobalKey<FormState>();
  final _formKeyReference = GlobalKey<FormState>();

  // ==================== CONTROLADORES ====================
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
  
  final _activityController = TextEditingController();
  final _operatingTimeController = TextEditingController();
  final _businessAddressController = TextEditingController();
  final _locationReferenceBusController = TextEditingController();
  final _zoneAddressController = TextEditingController();  
  final _businessCityController = TextEditingController();
  
  final _fullNameReferenceController = TextEditingController();
  final _addressReferenceController = TextEditingController();
  final _phoneReferenceController = TextEditingController();

  DateTime? _selectedBirthDate;
  int _typeSexId = 1;
  int _typeMaritalStatusId = 1;
  int _typeHouseConditionId = 1;
  int _tSectorId = 1;
  int _tDescriptionReferenceId = 1;
  int _tRatingReferenceId = 1;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadExistingData();
  }

  /// Cargar datos existentes en los campos
  void _loadExistingData() {
    final person = widget.personInfo.person;
    final activity = widget.personInfo.personActivityEconomic;
    final reference = widget.personInfo.personReference;

    // Datos Personales
    _fullNameController.text = person.fullName;
    _documentNumberController.text = person.documentNumber;
    _documentComplementController.text = person.documentNumberComplement ?? '';
    _homeAddressController.text = person.homeAddress;
    _neighborhoodController.text = person.neighborhood ?? '';
    _cityController.text = person.city;
    _locationReferenceController.text = person.locationReference ?? '';
    _phoneNumberController.text = person.phoneNumber;
    _periodResidenceController.text = person.periodResidence.toString();
    
    if (person.birthDate != null) {
      _selectedBirthDate = person.birthDate;
      _birthDateController.text = DateFormat('dd/MM/yyyy').format(person.birthDate!);
    }
    
    _typeSexId = person.typeSexId;
    _typeMaritalStatusId = person.typeMaritalStatusId;
    _typeHouseConditionId = person.typeHouseConditionId;

    // Actividad Económica
    if (activity != null) {
      _activityController.text = activity.activity;
      _operatingTimeController.text = activity.operatingTime.toString();
      _businessAddressController.text = activity.businessAddress;
      _locationReferenceBusController.text = activity.locationReference ?? '';
      _zoneAddressController.text = activity.zoneAddress ?? '';
      _businessCityController.text = activity.city;
      _tSectorId = activity.tSectorId;
    }

    // Referencia Personal
    if (reference != null) {
      _fullNameReferenceController.text = reference.fullNameReference;
      _addressReferenceController.text = reference.addressReference ?? '';
      _phoneReferenceController.text = reference.phoneNumberReference;
      _tDescriptionReferenceId = reference.tDescriptionReferenceId;
      _tRatingReferenceId = reference.tRatingReferenceId!;
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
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
    _activityController.dispose();
    _operatingTimeController.dispose();
    _businessAddressController.dispose();
    _locationReferenceBusController.dispose();
    _zoneAddressController.dispose();
    _businessCityController.dispose();
    _fullNameReferenceController.dispose();
    _addressReferenceController.dispose();
    _phoneReferenceController.dispose();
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
          _buildHeader(),
          _buildTabs(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              physics: const NeverScrollableScrollPhysics(),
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
              'Editar Cliente',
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

  Widget _buildPersonTab(TypologyProvider typologyProvider) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKeyPerson,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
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
            DropdownButtonFormField<int>(
              value: _typeSexId,
              decoration: const InputDecoration(
                labelText: 'Sexo *',
                prefixIcon: Icon(Icons.wc),
              ),
              items: const [
                DropdownMenuItem(value: 1, child: Text('Masculino')),
                DropdownMenuItem(value: 0, child: Text('Femenino')),
              ],
              onChanged: (value) => setState(() => _typeSexId = value!),
            ),
            const SizedBox(height: 16),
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
            TextFormField(
              controller: _neighborhoodController,
              decoration: const InputDecoration(
                labelText: 'Zona/Barrio',
                prefixIcon: Icon(Icons.location_city),
              ),
              textCapitalization: TextCapitalization.characters,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _locationReferenceController,
              decoration: const InputDecoration(
                labelText: 'Referencia ubicación',
                prefixIcon: Icon(Icons.location_on),
              ),
              textCapitalization: TextCapitalization.characters,
            ),
            const SizedBox(height: 16),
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
            TextFormField(
              controller: _periodResidenceController,
              decoration: const InputDecoration(
                labelText: 'Años de Residencia *',
                prefixIcon: Icon(Icons.access_time),
              ),
              keyboardType: TextInputType.number,
              validator: (value) => value?.isEmpty ?? true ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                if (_formKeyPerson.currentState!.validate()) {
                  _tabController.animateTo(1);
                }
              },
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Continuar'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityTab(TypologyProvider typologyProvider) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKeyActivity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _activityController,
              decoration: const InputDecoration(
                labelText: 'Actividad/Negocio *',
                prefixIcon: Icon(Icons.work),
              ),
              textCapitalization: TextCapitalization.characters,
              validator: (value) => value?.isEmpty ?? true ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 16),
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
            TextFormField(
              controller: _locationReferenceBusController,
              decoration: const InputDecoration(
                labelText: 'Ubicación referencia',
                prefixIcon: Icon(Icons.location_on),
              ),
              textCapitalization: TextCapitalization.characters,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _zoneAddressController,
              decoration: const InputDecoration(
                labelText: 'Zona / Barrio',
                prefixIcon: Icon(Icons.location_on),
              ),
              textCapitalization: TextCapitalization.characters,
            ),
            const SizedBox(height: 16),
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
                    onPressed: () {
                      if (_formKeyActivity.currentState!.validate()) {
                        _tabController.animateTo(2);
                      }
                    },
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

  Widget _buildReferenceTab(TypologyProvider typologyProvider) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKeyReference,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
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
            TextFormField(
              controller: _addressReferenceController,
              decoration: const InputDecoration(
                labelText: 'Dirección',
                prefixIcon: Icon(Icons.home),
              ),
              textCapitalization: TextCapitalization.characters,
            ),
            const SizedBox(height: 16),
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
                    onPressed: _updateAllData,
                    icon: const Icon(Icons.save),
                    label: const Text('Actualizar'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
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

  Future<void> _selectBirthDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedBirthDate ?? DateTime.now().subtract(const Duration(days: 6570)),
      firstDate: DateTime(1940),
      lastDate: DateTime.now(),
    );
    
    if (picked != null) {
      setState(() {
        _selectedBirthDate = picked;
        _birthDateController.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  /// Actualizar todos los datos
  Future<void> _updateAllData() async {
    if (!_formKeyReference.currentState!.validate()) {
      return;
    }

    AppLogger.separator(title: 'ACTUALIZANDO CLIENTE');

    final person = PersonModel(
      id: widget.personInfo.person.id,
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
      userRegister: 'admin',
    );

    final activity = PersonActivityEconomicModel(
      id: widget.personInfo.personActivityEconomic?.id,
      personId: widget.personInfo.person.id!,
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
      id: widget.personInfo.personReference?.id,
      personId: widget.personInfo.person.id!,
      tDescriptionReferenceId: _tDescriptionReferenceId,
      fullNameReference: _fullNameReferenceController.text.trim(),
      addressReference: _addressReferenceController.text.trim(),
      phoneNumberReference: _phoneReferenceController.text.trim(),
      userRegister: 'admin',
    );

    final clientProvider = context.read<ClientProvider>();
    
    AppLogger.info('Enviando actualización al backend...', tag: 'EditClient');
    
    final success = await clientProvider.updateClient(
      person: person,
      activity: activity,
      reference: reference,
    );

    if (success && mounted) {
      AppLogger.success('Cliente actualizado exitosamente', tag: 'EditClient');
      AppLogger.separator();
      
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✓ Cliente actualizado exitosamente'),
          backgroundColor: Colors.orange,
        ),
      );
    } else if (mounted) {
      AppLogger.error('Error al actualizar cliente', error: clientProvider.error, tag: 'EditClient');
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${clientProvider.error}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}