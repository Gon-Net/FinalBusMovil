class ApiConstants {
  // Cambia esta URL por la URL de tu backend
  static const String baseUrl = 'http://10.0.2.2:5000/api';
  
  // Endpoints de Autenticación
  static const String authEndpoint = '/auth';
  static const String loginEndpoint = '/Auth/login';
  static const String logoutEndpoint = '/auth/logout';

  // Endpoints
  static const String personInfoEndpoint = '/PersonInfo/complete-info';

  static const String personAddEndpoint = '/Persons';  
  static const String personAddActivityEconomicEndpoint = '/PersonActivityEconomic';
  static const String personAddReferenceEndpoint = '/PersonReference';

  static const String personUpdEndpoint = '/Persons';  
  static const String personUpdActivityEconomicEndpoint = '/PersonActivityEconomic';
  static const String personUpdReferenceEndpoint = '/PersonReference';

  static const String personDelEndpoint = '/Persons';  
  static const String personDelActivityEconomicEndpoint = '/PersonActivityEconomic';
  static const String personDelReferenceEndpoint = '/PersonReference';

  // Endpoints de Créditos
  static const String creditGetAllEndpoint = '/CreditRequest';  
  static const String creditInfoEndpoint = '/creditinfo';
  static const String creditEndpoint = '/credit';  

  // Endpoints de Tipologías (Catálogos)
  static const String typologyEndpoint = '/Typology';
  static const String creditPurposeEndpoint = '/Typology/credit-purpose';
  static const String descriptionReferenceEndpoint = '/Typology/description-reference';
  static const String houseConditionEndpoint = '/Typology/house-condition';
  static const String maritalStatusEndpoint = '/Typology/marital-status';
  static const String payFrequencyEndpoint = '/Typology/pay-frecuency';
  static const String ratingReferenceEndpoint = '/Typology/rating-reference';
  static const String sectorEndpoint = '/Typology/sector';
  
  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}