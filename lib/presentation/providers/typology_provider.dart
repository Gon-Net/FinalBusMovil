import 'package:flutter/material.dart';
import '../../data/models/typology_model.dart';
import '../../data/repositories/typology_repository.dart';
import '../../core/utils/app_logger.dart';

/// Provider para gestionar el estado de todas las tipologías
class TypologyProvider with ChangeNotifier {
  final TypologyRepository _repository = TypologyRepository();

  // Estados de las tipologías
  List<TypologyModel> _creditPurposes = [];
  List<TypologyModel> _descriptionReferences = [];
  List<TypologyModel> _houseConditions = [];
  List<TypologyModel> _maritalStatuses = [];
  List<TypologyModel> _payFrequencies = [];
  List<TypologyModel> _ratingReferences = [];
  List<TypologyModel> _sectors = [];

  // Estados de carga y error
  bool _isLoading = false;
  String? _error;
  bool _isInitialized = false;

  // Getters
  List<TypologyModel> get creditPurposes => _creditPurposes;
  List<TypologyModel> get descriptionReferences => _descriptionReferences;
  List<TypologyModel> get houseConditions => _houseConditions;
  List<TypologyModel> get maritalStatuses => _maritalStatuses;
  List<TypologyModel> get payFrequencies => _payFrequencies;
  List<TypologyModel> get ratingReferences => _ratingReferences;
  List<TypologyModel> get sectors => _sectors;
  
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isInitialized => _isInitialized;

  /// Cargar todas las tipologías de una vez
  Future<void> loadAllTypologies() async {
    if (_isInitialized) {
      AppLogger.info('Tipologías ya cargadas, omitiendo...', tag: 'TypologyProvider');
      return;
    }

    AppLogger.info('Iniciando carga de tipologías...', tag: 'TypologyProvider');
    
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final allTypologies = await _repository.getAllTypologies();

      _creditPurposes = allTypologies['creditPurposes'] ?? [];
      _descriptionReferences = allTypologies['descriptionReferences'] ?? [];
      _houseConditions = allTypologies['houseConditions'] ?? [];
      _maritalStatuses = allTypologies['maritalStatuses'] ?? [];
      _payFrequencies = allTypologies['payFrequencies'] ?? [];
      _ratingReferences = allTypologies['ratingReferences'] ?? [];
      _sectors = allTypologies['sectors'] ?? [];

      _isInitialized = true;
      _isLoading = false;
      
      AppLogger.success(
        'Tipologías inicializadas correctamente',
        tag: 'TypologyProvider',
      );
      
      AppLogger.info(
        'Resumen: CP=${_creditPurposes.length}, DR=${_descriptionReferences.length}, HC=${_houseConditions.length}, MS=${_maritalStatuses.length}, PF=${_payFrequencies.length}, RR=${_ratingReferences.length}, S=${_sectors.length}',
        tag: 'TypologyProvider',
      );
      
      notifyListeners();
    } catch (e, stackTrace) {
      _error = e.toString();
      _isLoading = false;
      
      AppLogger.error(
        'Error al cargar tipologías',
        error: e,
        stackTrace: stackTrace,
        tag: 'TypologyProvider',
      );
      
      notifyListeners();
    }
  }

  /// Recargar todas las tipologías
  Future<void> reloadAllTypologies() async {
    AppLogger.info('Recargando tipologías...', tag: 'TypologyProvider');
    _isInitialized = false;
    await loadAllTypologies();
  }

  /// Limpiar error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  /// Buscar por ID
  TypologyModel? findById(List<TypologyModel> list, int id) {
    try {
      return list.firstWhere((item) => item.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Obtener resumen de tipologías cargadas
  Map<String, int> getSummary() {
    return {
      'creditPurposes': _creditPurposes.length,
      'descriptionReferences': _descriptionReferences.length,
      'houseConditions': _houseConditions.length,
      'maritalStatuses': _maritalStatuses.length,
      'payFrequencies': _payFrequencies.length,
      'ratingReferences': _ratingReferences.length,
      'sectors': _sectors.length,
    };
  }
}