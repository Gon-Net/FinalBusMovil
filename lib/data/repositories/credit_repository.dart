import '../models/credit_model.dart';
import '../services/api_service.dart';
import '../../core/constants/api_constants.dart';
import '../../core/utils/app_logger.dart';

class CreditRepository {
  final ApiService _apiService = ApiService();

  // Obtener todos los créditos
  Future<List<CreditModel>> getAllCredits() async {
    AppLogger.info('Obteniendo todos los créditos', tag: 'CreditRepository');
    
    try {
      final response = await _apiService.get(ApiConstants.creditGetAllEndpoint);
      
      if (response is List) {
        final credits = response.map((json) => CreditModel.fromJson(json)).toList();
        AppLogger.success('${credits.length} créditos obtenidos', tag: 'CreditRepository');
        return credits;
      }
      
      return [];
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error al obtener créditos',
        error: e,
        stackTrace: stackTrace,
        tag: 'CreditRepository',
      );
      throw Exception('Error al obtener créditos: $e');
    }
  }

  // Crear crédito
  Future<CreditModel> createCredit(CreditModel credit) async {
    AppLogger.info('Creando crédito', tag: 'CreditRepository');
    
    try {
      final response = await _apiService.post(
        ApiConstants.creditEndpoint,
        credit.toJson(),
      );
      
      AppLogger.success('Crédito creado exitosamente', tag: 'CreditRepository');
      return CreditModel.fromJson(response);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error al crear crédito',
        error: e,
        stackTrace: stackTrace,
        tag: 'CreditRepository',
      );
      throw Exception('Error al crear crédito: $e');
    }
  }

  // Actualizar crédito
  Future<CreditModel> updateCredit(int id, CreditModel credit) async {
    AppLogger.info('Actualizando crédito ID: $id', tag: 'CreditRepository');
    
    try {
      final response = await _apiService.put(
        '${ApiConstants.creditEndpoint}/$id',
        credit.toJson(),
      );
      
      AppLogger.success('Crédito actualizado exitosamente', tag: 'CreditRepository');
      return CreditModel.fromJson(response);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error al actualizar crédito',
        error: e,
        stackTrace: stackTrace,
        tag: 'CreditRepository',
      );
      throw Exception('Error al actualizar crédito: $e');
    }
  }

  // Eliminar crédito
  Future<void> deleteCredit(int id) async {
    AppLogger.info('Eliminando crédito ID: $id', tag: 'CreditRepository');
    
    try {
      await _apiService.delete('${ApiConstants.creditEndpoint}/$id');
      AppLogger.success('Crédito eliminado exitosamente', tag: 'CreditRepository');
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error al eliminar crédito',
        error: e,
        stackTrace: stackTrace,
        tag: 'CreditRepository',
      );
      throw Exception('Error al eliminar crédito: $e');
    }
  }
}