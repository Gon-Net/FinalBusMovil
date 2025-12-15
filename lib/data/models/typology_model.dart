/// Modelo base para todas las tipologías
/// Usado para: 
/// credit-purpose, description-reference, house-condition,
/// marital-status, pay-frequency, rating-reference, sector
class TypologyModel {
  final int id;
  final String description;
  final DateTime? registerDate;

  TypologyModel({
    required this.id,
    required this.description,
    this.registerDate,
  });

  factory TypologyModel.fromJson(Map<String, dynamic> json) {
    return TypologyModel(
      id: json['id'] ?? 0,
      description: json['description'] ?? '',
      registerDate: json['registerDate'] != null ? DateTime.parse(json['registerDate']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'description': description,
      if (registerDate != null) 'registerDate': registerDate!.toIso8601String(),
    };
  }

  @override
  String toString() => description;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TypologyModel && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}