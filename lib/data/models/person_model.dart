class PersonModel {
  final int? id;
  final String fullName;
  final String documentNumber;
  final String? documentNumberComplement;
  final String? documentNumberExpedition;
  final DateTime? birthDate;
  final int typeSexId;
  final int typeMaritalStatusId;
  final String homeAddress;
  final String? neighborhood;
  final String city;
  final String? locationReference;
  final double? latitude;
  final double? longitude;
  final String phoneNumber;
  final int typeHouseConditionId;
  final int periodResidence;
  final String userRegister;

  PersonModel({
    this.id,
    required this.fullName,
    required this.documentNumber,
    this.documentNumberComplement,
    this.documentNumberExpedition,
    this.birthDate,
    required this.typeSexId,
    required this.typeMaritalStatusId,
    required this.homeAddress,
    this.neighborhood,
    required this.city,
    this.locationReference,
    this.latitude,
    this.longitude,
    required this.phoneNumber,
    required this.typeHouseConditionId,
    required this.periodResidence,
    required this.userRegister,
  });

  factory PersonModel.fromJson(Map<String, dynamic> json) {
    return PersonModel(
      id: json['id'],
      fullName: json['fullName'] ?? '',
      documentNumber: json['documentNumber'] ?? '',
      documentNumberComplement: json['documentNumberComplement'],
      documentNumberExpedition: json['documentNumberExpedition'],
      birthDate: json['birthDate'] != null ? DateTime.parse(json['birthDate']) : null,
      typeSexId: json['typeSexId'] ?? 0,
      typeMaritalStatusId: json['typeMaritalStatusId'] ?? 0,
      homeAddress: json['homeAddress'] ?? '',
      neighborhood: json['neighborhood'],
      city: json['city'] ?? '',
      locationReference: json['locationReference'],
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
      phoneNumber: json['phoneNumber'] ?? '',
      typeHouseConditionId: json['typeHouseConditionId'] ?? 0,
      periodResidence: json['periodResidence'] ?? 0,
      userRegister: json['userRegister'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'fullName': fullName,
      'documentNumber': documentNumber,
      'documentNumberComplement': documentNumberComplement ?? '',
      'documentNumberExpedition': documentNumberExpedition ?? '',
      'birthDate': birthDate?.toIso8601String(),
      'typeSexId': typeSexId,
      'typeMaritalStatusId': typeMaritalStatusId,
      'homeAddress': homeAddress,
      'neighborhood': neighborhood ?? '',
      'city': city,
      'locationReference': locationReference ?? '',
      'latitude': latitude,
      'longitude': longitude,
      'phoneNumber': phoneNumber,
      'typeHouseConditionId': typeHouseConditionId,
      'periodResidence': periodResidence,
      'userRegister': userRegister,
    };
  }
}