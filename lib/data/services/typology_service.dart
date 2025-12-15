import '../models/typology_model.dart';
import 'api_service.dart';
import '../../core/constants/api_constants.dart';
import '../../core/utils/app_logger.dart';

/// Servicio para obtener todas las tipologías (catálogos)
class TypologyService {
  final ApiService _apiService = ApiService();

  /// Obtener propósitos de crédito
  Future<List<TypologyModel>> getCreditPurposes() async {
    return _getTypology(
      endpoint: ApiConstants.creditPurposeEndpoint,
      typeName: 'CreditPurpose',
    );
  }

  /// Obtener descripciones de referencia
  Future<List<TypologyModel>> getDescriptionReferences() async {
    return _getTypology(
      endpoint: ApiConstants.descriptionReferenceEndpoint,
      typeName: 'DescriptionReference',
    );
  }

  /// Obtener condiciones de vivienda
  Future<List<TypologyModel>> getHouseConditions() async {
    return _getTypology(
      endpoint: ApiConstants.houseConditionEndpoint,
      typeName: 'HouseCondition',
    );
  }

  /// Obtener estados civiles
  Future<List<TypologyModel>> getMaritalStatuses() async {
    return _getTypology(
      endpoint: ApiConstants.maritalStatusEndpoint,
      typeName: 'MaritalStatus',
    );
  }

  /// Obtener frecuencias de pago
  Future<List<TypologyModel>> getPayFrequencies() async {
    return _getTypology(
      endpoint: ApiConstants.payFrequencyEndpoint,
      typeName: 'PayFrequency',
    );
  }

  /// Obtener calificaciones de referencia
  Future<List<TypologyModel>> getRatingReferences() async {
    return _getTypology(
      endpoint: ApiConstants.ratingReferenceEndpoint,
      typeName: 'RatingReference',
    );
  }

  /// Obtener sectores económicos
  Future<List<TypologyModel>> getSectors() async {
    return _getTypology(
      endpoint: ApiConstants.sectorEndpoint,
      typeName: 'Sector',
    );
  }

  /// Método privado genérico para obtener cualquier tipología
  Future<List<TypologyModel>> _getTypology({
    required String endpoint,
    required String typeName,
  }) async {
    AppLogger.info('Obteniendo $typeName...', tag: 'Typology');
    
    try {
      final response = await _apiService.get(endpoint);
      
      if (response == null) {
        AppLogger.warning('Respuesta null para $typeName', tag: 'Typology');
        return [];
      }

      if (response is List) {
        final typologies = response
            .map((json) => TypologyModel.fromJson(json))
            .toList();
        
        AppLogger.success(
          '$typeName: ${typologies.length} elementos cargados',
          tag: 'Typology',
        );
        
        return typologies;
      }

      AppLogger.error(
        'Formato inválido para $typeName (esperaba List, recibió ${response.runtimeType})',
        tag: 'Typology',
      );
      
      return [];
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error obteniendo $typeName',
        error: e,
        stackTrace: stackTrace,
        tag: 'Typology',
      );
      rethrow;
    }
  }

  /// Obtener todas las tipologías de una vez
  Future<Map<String, List<TypologyModel>>> getAllTypologies() async {
    AppLogger.separator(title: 'CARGANDO TODAS LAS TIPOLOGÍAS');
    
    try {
      final results = await Future.wait([
        getCreditPurposes(),
        getDescriptionReferences(),
        getHouseConditions(),
        getMaritalStatuses(),
        getPayFrequencies(),
        getRatingReferences(),
        getSectors(),
      ]);

      final allTypologies = {
        'creditPurposes': results[0],
        'descriptionReferences': results[1],
        'houseConditions': results[2],
        'maritalStatuses': results[3],
        'payFrequencies': results[4],
        'ratingReferences': results[5],
        'sectors': results[6],
      };

      final totalItems = allTypologies.values.fold<int>(
        0, 
        (sum, list) => sum + list.length,
      );

      AppLogger.success(
        'Todas las tipologías cargadas - Total: $totalItems elementos',
        tag: 'Typology',
      );
      AppLogger.separator();
      
      return allTypologies;
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error obteniendo todas las tipologías',
        error: e,
        stackTrace: stackTrace,
        tag: 'Typology',
      );
      rethrow;
    }
  }
}