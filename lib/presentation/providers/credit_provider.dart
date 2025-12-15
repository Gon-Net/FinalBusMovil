import 'package:flutter/material.dart';
import '../../data/models/credit_model.dart';
import '../../data/repositories/credit_repository.dart';
import '../../core/utils/app_logger.dart';

class CreditProvider with ChangeNotifier {
  final CreditRepository _repository = CreditRepository();
  
  List<CreditModel> _credits = [];
  List<CreditModel> _filteredCredits = [];
  bool _isLoading = false;
  String? _error;
  String _searchQuery = '';

  List<CreditModel> get credits => _filteredCredits;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get searchQuery => _searchQuery;

  // Cargar todos los créditos
  Future<void> loadCredits() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _credits = await _repository.getAllCredits();
      _filteredCredits = List.from(_credits);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Buscar créditos
  void searchCredits(String query) {
    _searchQuery = query.toLowerCase();
    
    if (_searchQuery.isEmpty) {
      _filteredCredits = List.from(_credits);
    } else {
      _filteredCredits = _credits.where((credit) {
        final codeCredit = (credit.codeCredit ?? '').toLowerCase();
        final amount = credit.requestAmount.toString();
        final personId = credit.personId.toString();
        
        return codeCredit.contains(_searchQuery) ||
               amount.contains(_searchQuery) ||
               personId.contains(_searchQuery);
      }).toList();
    }
    
    notifyListeners();
  }

  // Crear crédito
  Future<bool> createCredit(CreditModel credit) async {
    try {
      _isLoading = true;
      notifyListeners();

      await _repository.createCredit(credit);
      await loadCredits();
      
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

  // Actualizar crédito
  Future<bool> updateCredit(CreditModel credit) async {
    try {
      _isLoading = true;
      notifyListeners();

      await _repository.updateCredit(credit.id!, credit);
      await loadCredits();
      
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

  // Eliminar crédito
  Future<bool> deleteCredit(int creditId) async {
    try {
      _isLoading = true;
      notifyListeners();

      await _repository.deleteCredit(creditId);
      await loadCredits();
      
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