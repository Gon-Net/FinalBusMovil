import 'package:flutter/material.dart';
import '../../data/models/person_info_model.dart';
import '../../data/models/person_model.dart';
import '../../data/models/person_activity_economic_model.dart';
import '../../data/models/person_reference_model.dart';
import '../../data/repositories/person_repository.dart';

class ClientProvider with ChangeNotifier {
  final PersonRepository _repository = PersonRepository();
  
  List<PersonInfoModel> _clients = [];
  List<PersonInfoModel> _filteredClients = [];
  bool _isLoading = false;
  String? _error;
  String _searchQuery = '';

  List<PersonInfoModel> get clients => _filteredClients;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get searchQuery => _searchQuery;

  // Cargar todos los clientes
  Future<void> loadClients() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _clients = await _repository.getAllPersonsInfo();
      _filteredClients = List.from(_clients);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Buscar clientes
  void searchClients(String query) {
    _searchQuery = query.toLowerCase();
    
    if (_searchQuery.isEmpty) {
      _filteredClients = List.from(_clients);
    } else {
      _filteredClients = _clients.where((client) {
        final fullName = client.person.fullName.toLowerCase();
        final documentNumber = client.person.documentNumber.toLowerCase();
        final phoneNumber = client.person.phoneNumber.toLowerCase();
        
        return fullName.contains(_searchQuery) ||
               documentNumber.contains(_searchQuery) ||
               phoneNumber.contains(_searchQuery);
      }).toList();
    }
    
    notifyListeners();
  }

  // Crear cliente completo
  Future<bool> createClient({
    required PersonModel person,
    PersonActivityEconomicModel? activity,
    PersonReferenceModel? reference,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Crear persona
      final createdPerson = await _repository.createPerson(person);
      
      final personId = createdPerson.id!;

      // Crear actividad económica si existe
      PersonActivityEconomicModel? createdActivity;
      if (activity != null) {
        final activityWithPersonId = PersonActivityEconomicModel(
          personId: personId,
          activity: activity.activity,
          operatingTime: activity.operatingTime,
          tSectorId: activity.tSectorId,
          businessAddress: activity.businessAddress,
          zoneAddress: activity.zoneAddress,
          city: activity.city,
          locationReference: activity.locationReference,
          userRegister: activity.userRegister,
        );
        createdActivity = await _repository.createActivityEconomic(activityWithPersonId);
      }

      // Crear referencia personal si existe
      PersonReferenceModel? createdReference;
      if (reference != null) {
        final referenceWithPersonId = PersonReferenceModel(
          personId: personId,
          tDescriptionReferenceId: reference.tDescriptionReferenceId,
          fullNameReference: reference.fullNameReference,
          addressReference: reference.addressReference,
          phoneNumberReference: reference.phoneNumberReference,
          tRatingReferenceId: reference.tRatingReferenceId,
          userRegister: reference.userRegister,
        );
        createdReference = await _repository.createReference(referenceWithPersonId);
      }

      // Recargar lista
      await loadClients();
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }

  }

    // Actualizar cliente completo
  Future<bool> updateClient({
    required PersonModel person,
    required PersonActivityEconomicModel activity,
    required PersonReferenceModel reference,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Actualizar persona
      await _repository.updatePerson(person.id!, person);

      // Actualizar actividad económica
      if (activity.id != null) {
        await _repository.updateActivityEconomic(activity.id!, activity);
      } else {
        await _repository.createActivityEconomic(activity);
      }

      // Actualizar referencia personal
      if (reference.id != null) {
        await _repository.updateReference(reference.id!, reference);
      } else {
        await _repository.createReference(reference);
      }

      // Recargar lista
      await loadClients();
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Eliminar cliente
  Future<bool> deleteClient(int personId) async {
    try {
      _isLoading = true;
      notifyListeners();

      await _repository.deletePerson(personId);
      await loadClients();
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Limpiar error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}