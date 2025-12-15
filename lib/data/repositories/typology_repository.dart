import '../models/typology_model.dart';
import '../services/typology_service.dart';

/// Repositorio para gestionar las tipologías
/// Agrega una capa de abstracción entre el servicio y los providers
class TypologyRepository {
  final TypologyService _service = TypologyService();

  // Propósitos de crédito
  Future<List<TypologyModel>> getCreditPurposes() async {
    try {
      return await _service.getCreditPurposes();
    } catch (e) {
      throw Exception('Error al obtener propósitos de crédito: $e');
    }
  }

  // Descripciones de referencia
  Future<List<TypologyModel>> getDescriptionReferences() async {
    try {
      return await _service.getDescriptionReferences();
    } catch (e) {
      throw Exception('Error al obtener descripciones de referencia: $e');
    }
  }

  // Condiciones de vivienda
  Future<List<TypologyModel>> getHouseConditions() async {
    try {
      return await _service.getHouseConditions();
    } catch (e) {
      throw Exception('Error al obtener condiciones de vivienda: $e');
    }
  }

  // Estados civiles
  Future<List<TypologyModel>> getMaritalStatuses() async {
    try {
      return await _service.getMaritalStatuses();
    } catch (e) {
      throw Exception('Error al obtener estados civiles: $e');
    }
  }

  // Frecuencias de pago
  Future<List<TypologyModel>> getPayFrequencies() async {
    try {
      return await _service.getPayFrequencies();
    } catch (e) {
      throw Exception('Error al obtener frecuencias de pago: $e');
    }
  }

  // Calificaciones de referencia
  Future<List<TypologyModel>> getRatingReferences() async {
    try {
      return await _service.getRatingReferences();
    } catch (e) {
      throw Exception('Error al obtener calificaciones de referencia: $e');
    }
  }

  // Sectores económicos
  Future<List<TypologyModel>> getSectors() async {
    try {
      return await _service.getSectors();
    } catch (e) {
      throw Exception('Error al obtener sectores: $e');
    }
  }

  // Obtener todas las tipologías
  Future<Map<String, List<TypologyModel>>> getAllTypologies() async {
    try {
      return await _service.getAllTypologies();
    } catch (e) {
      throw Exception('Error al obtener todas las tipologías: $e');
    }
  }
}