import 'person_model.dart';
import 'person_activity_economic_model.dart';
import 'person_reference_model.dart';

class PersonInfoModel {
  final PersonModel person;
  final PersonActivityEconomicModel? personActivityEconomic;
  final PersonReferenceModel? personReference;

  PersonInfoModel({
    required this.person,
    this.personActivityEconomic,
    this.personReference,
  });

  factory PersonInfoModel.fromJson(Map<String, dynamic> json) {
    return PersonInfoModel(
      person: PersonModel.fromJson(json['person']),
      personActivityEconomic: json['personActivityEconomic'] != null
          ? PersonActivityEconomicModel.fromJson(json['personActivityEconomic'])
          : null,
      personReference: json['personReference'] != null
          ? PersonReferenceModel.fromJson(json['personReference'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'person': person.toJson(),
      if (personActivityEconomic != null)
        'personActivityEconomic': personActivityEconomic!.toJson(),
      if (personReference != null)
        'personReference': personReference!.toJson(),
    };
  }
}