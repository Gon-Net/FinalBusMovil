import 'dart:developer' as developer;
import '../models/person_model.dart';
import '../models/person_activity_economic_model.dart';
import '../models/person_reference_model.dart';
import '../models/person_info_model.dart';
import '../services/api_service.dart';
import '../../core/constants/api_constants.dart';

class PersonRepository {
  final ApiService _apiService = ApiService();

  // GETALL Obtener todos los clientes con información completa
  Future<List<PersonInfoModel>> getAllPersonsInfo() async {
    developer.log('=== INICIO getAllPersonsInfo ===', name: 'PersonRepository');
    
    try {
      final endpoint = ApiConstants.personInfoEndpoint;
      developer.log('Llamando a endpoint: ${ApiConstants.baseUrl}$endpoint', name: 'PersonRepository');
      
      final response = await _apiService.get(endpoint);      
      developer.log('Respuesta recibida. Tipo: ${response.runtimeType}', name: 'PersonRepository');
      
      if (response == null) {
        developer.log('ERROR: Respuesta es null', name: 'PersonRepository', error: 'Response is null');
        return [];
      }
      
      if (response is List) {
        developer.log('Respuesta es una lista con ${response.length} elementos', name: 'PersonRepository');
        
        try {
          final persons = response.map((json) {
            developer.log(
              'Procesando item: ${json.toString().substring(0, json.toString().length > 100 ? 100 : json.toString().length)}...',
              name: 'PersonRepository',
            );
            return PersonInfoModel.fromJson(json);
          }).toList();
          
          developer.log('✓ ${persons.length} clientes procesados exitosamente', name: 'PersonRepository');
          
          return persons;
        } catch (parseError) {
          developer.log(
            'ERROR al parsear JSON',
            name: 'PersonRepository',
            error: parseError,
            stackTrace: StackTrace.current,
          );
          throw Exception('Error al parsear datos: $parseError');
        }
      } else {
        developer.log(
          'ERROR: Respuesta no es una lista. Es: ${response.runtimeType}',
          name: 'PersonRepository',
          error: 'Invalid response type',
        );
        throw Exception('Formato de respuesta inválido: esperaba List, recibió ${response.runtimeType}');
      }
    } catch (e, stackTrace) {
      developer.log(
        '❌ ERROR en getAllPersonsInfo',
        name: 'PersonRepository',
        error: e,
        stackTrace: stackTrace,
      );
      throw Exception('Error al obtener clientes: $e');
    } finally {
      developer.log(
        '=== FIN getAllPersonsInfo ===',
        name: 'PersonRepository',
      );
    }
  }

  // Crear persona
  Future<PersonModel> createPerson(PersonModel person) async {
    
    developer.log('Creando persona: ${person.fullName}', name: 'PersonRepository');
    
    try {
      final response = await _apiService.post(
        ApiConstants.personAddEndpoint,
        person.toJson(),
      );
      
      developer.log('Persona creada exitosamente', name: 'PersonRepository');

      return PersonModel.fromJson(response);

    } catch (e, stackTrace) {
      developer.log('ERROR al crear persona', name: 'PersonRepository', error: e, stackTrace: stackTrace);
      throw Exception('Error al crear persona: $e');
    }
  }

  // Actualizar persona
  Future<PersonModel> updatePerson(int id, PersonModel person) async {

    developer.log('Actualizando persona ID: $id', name: 'PersonRepository');
    
    try {
      final response = await _apiService.put(
        '${ApiConstants.personUpdEndpoint}/$id',
        person.toJson(),
      );
      
      developer.log('Persona actualizada exitosamente', name: 'PersonRepository');
      return PersonModel.fromJson(response);
    } catch (e, stackTrace) {
      developer.log( 'ERROR al actualizar persona', name: 'PersonRepository', error: e, stackTrace: stackTrace);
      throw Exception('Error al actualizar persona: $e');
    }
  }

  // Eliminar persona
  Future<void> deletePerson(int id) async {
    developer.log('Eliminando persona ID: $id', name: 'PersonRepository');
    
    try {
      await _apiService.delete('${ApiConstants.personDelEndpoint}/$id');
      developer.log('Persona eliminada exitosamente', name: 'PersonRepository');

    } catch (e, stackTrace) {
      developer.log('ERROR al eliminar persona', name: 'PersonRepository', error: e, stackTrace: stackTrace);
      throw Exception('Error al eliminar persona: $e');
    }
  }

  // Crear actividad económica
  Future<PersonActivityEconomicModel> createActivityEconomic(
      PersonActivityEconomicModel activity) async {
    developer.log('Creando actividad económica', name: 'PersonRepository');
    
    try {
      final response = await _apiService.post(
        ApiConstants.personAddActivityEconomicEndpoint,
        activity.toJson(),
      );
      
      developer.log('Actividad económica creada exitosamente', name: 'PersonRepository');
      return PersonActivityEconomicModel.fromJson(response);

    } catch (e, stackTrace) {
      developer.log('ERROR al crear actividad económica', name: 'PersonRepository', error: e, stackTrace: stackTrace);
      throw Exception('Error al crear actividad económica: $e');
    }
  }

  // Actualizar actividad económica
  Future<PersonActivityEconomicModel> updateActivityEconomic(
      int id, PersonActivityEconomicModel activity) async {
    developer.log('Actualizando actividad económica ID: $id', name: 'PersonRepository');
    
    try {
      final response = await _apiService.put(
        '${ApiConstants.personUpdActivityEconomicEndpoint}/$id',
        activity.toJson(),
      );
      
      developer.log('Actividad económica actualizada exitosamente', name: 'PersonRepository');
      return PersonActivityEconomicModel.fromJson(response);
    } catch (e, stackTrace) {
      developer.log('ERROR al actualizar actividad económica', name: 'PersonRepository', error: e, stackTrace: stackTrace);
      throw Exception('Error al actualizar actividad económica: $e');
    }
  }

  // Crear referencia personal
  Future<PersonReferenceModel> createReference(
      PersonReferenceModel reference) async {
    developer.log('Creando referencia personal', name: 'PersonRepository');
    
    try {
      final response = await _apiService.post(
        ApiConstants.personAddReferenceEndpoint,
        reference.toJson(),
      );
      
      developer.log('Referencia personal creada exitosamente', name: 'PersonRepository');
      return PersonReferenceModel.fromJson(response);

    } catch (e, stackTrace) {
      developer.log('ERROR al crear referencia personal', name: 'PersonRepository', error: e, stackTrace: stackTrace);
      throw Exception('Error al crear referencia personal: $e');
    }
  }

  // Actualizar referencia personal
  Future<PersonReferenceModel> updateReference(
      int id, PersonReferenceModel reference) async {
    developer.log('Actualizando referencia personal ID: $id', name: 'PersonRepository');
    
    try {
      final response = await _apiService.put(
        '${ApiConstants.personUpdReferenceEndpoint}/$id',
        reference.toJson(),
      );
      
      developer.log('Referencia personal actualizada exitosamente', name: 'PersonRepository');
      return PersonReferenceModel.fromJson(response);

    } catch (e, stackTrace) {
      developer.log('ERROR al actualizar referencia personal', name: 'PersonRepository', error: e, stackTrace: stackTrace);
      throw Exception('Error al actualizar referencia personal: $e');
    }
  }
}