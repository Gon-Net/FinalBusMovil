class PersonActivityEconomicModel {
  final int? id;
  final int personId;
  final String activity;
  final int operatingTime;
  final int tSectorId;
  final String businessAddress;
  final String? zoneAddress;
  final String city;
  final String? locationReference;
  final DateTime? registerDate;
  final DateTime? modificationDate;
  final String userRegister;
  final String state;

  PersonActivityEconomicModel({
    this.id,
    required this.personId,
    required this.activity,
    required this.operatingTime,
    required this.tSectorId,
    required this.businessAddress,
    this.zoneAddress,
    required this.city,
    this.locationReference,
    this.registerDate,
    this.modificationDate,
    required this.userRegister,
    this.state = 'A',
  });

  factory PersonActivityEconomicModel.fromJson(Map<String, dynamic> json) {
    return PersonActivityEconomicModel(
      id: json['id'],
      personId: json['personId'] ?? 0,
      activity: json['activity'] ?? '',
      operatingTime: json['operatingTime'] ?? 0,
      tSectorId: json['tSectorId'] ?? 0,
      businessAddress: json['businessAddress'] ?? '',
      zoneAddress: json['zoneAddress'],
      city: json['city'] ?? '',
      locationReference: json['locationReference'],
      registerDate: json['registerDate'] != null ? DateTime.parse(json['registerDate']) : null,
      modificationDate: json['modificationDate'] != null ? DateTime.parse(json['modificationDate']) : null,
      userRegister: json['userRegister'] ?? '',
      state: json['state'] ?? 'A',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'personId': personId,
      'activity': activity,
      'operatingTime': operatingTime,
      'tSectorId': tSectorId,
      'businessAddress': businessAddress,
      'zoneAddress': zoneAddress,
      'city': city,
      'locationReference': locationReference,
      'registerDate': registerDate?.toIso8601String(),
      'modificationDate': modificationDate?.toIso8601String(),
      'userRegister': userRegister,
      'state': state,
    };
  }
}