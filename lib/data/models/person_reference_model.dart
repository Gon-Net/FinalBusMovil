class PersonReferenceModel {
  final int? id;
  final int personId;
  final int tDescriptionReferenceId;
  final String fullNameReference;
  final String? addressReference;
  final String phoneNumberReference;
  final int? tRatingReferenceId;
  final DateTime? registerDate;
  final DateTime? modificationDate;
  final String userRegister;
  final String state;

  PersonReferenceModel({
    this.id,
    required this.personId,
    required this.tDescriptionReferenceId,
    required this.fullNameReference,
    this.addressReference,
    required this.phoneNumberReference,
    this.tRatingReferenceId,
    this.registerDate,
    this.modificationDate,
    required this.userRegister,
    this.state = 'A',
  });

  factory PersonReferenceModel.fromJson(Map<String, dynamic> json) {
    return PersonReferenceModel(
      id: json['id'],
      personId: json['personId'] ?? 0,
      tDescriptionReferenceId: json['tDescriptionReferenceId'] ?? 0,
      fullNameReference: json['fullNameReference'] ?? '',
      addressReference: json['addressReference'],
      phoneNumberReference: json['phoneNumberReference'] ?? '',
      tRatingReferenceId: json['tRatingReferenceId'],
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
      'tDescriptionReferenceId': tDescriptionReferenceId,
      'fullNameReference': fullNameReference,
      'addressReference': addressReference,
      'phoneNumberReference': phoneNumberReference,
      'tRatingReferenceId': tRatingReferenceId,
      'registerDate': registerDate?.toIso8601String(),
      'modificationDate': modificationDate?.toIso8601String(),
      'userRegister': userRegister,
      'state': state,
    };
  }
}