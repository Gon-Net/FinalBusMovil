class CreditModel {
  final int? id;
  final int personId;
  final int? personGuaranteeId;
  final DateTime? requestDate;
  final int tCreditPurposeId;
  final String specificationCredit;
  final double requestAmount;
  final int tPayFrequencyId;
  final int numberOfMonths;
  final double interestRate;
  final String? creditState;
  final double? quotaAmountPay;
  final DateTime? disbursementDate;
  final String? codeCredit;
  final int? numberOfQuotas;
  final int? advisorId;
  final DateTime? registerDate;
  final DateTime? modificationDate;
  final String userRegister;
  final String? state;

  CreditModel({
    this.id,
    required this.personId,
    this.personGuaranteeId,
    this.requestDate,
    required this.tCreditPurposeId,
    required this.specificationCredit,
    required this.requestAmount,
    required this.tPayFrequencyId,
    required this.numberOfMonths,
    required this.interestRate,
    this.creditState,
    this.quotaAmountPay,
    this.disbursementDate,
    this.codeCredit,
    this.numberOfQuotas,
    this.advisorId,
    this.registerDate,
    this.modificationDate,
    required this.userRegister,
    this.state,
  });

  factory CreditModel.fromJson(Map<String, dynamic> json) {
    return CreditModel(
      id: json['id'],
      personId: json['personId'] ?? 0,
      personGuaranteeId: json['personGuaranteeId'],
      requestDate: json['requestDate'] != null ? DateTime.parse(json['requestDate']) : null,
      tCreditPurposeId: json['tCreditPurposeId'] ?? 0,
      specificationCredit: json['specificationCredit'] ?? '',
      requestAmount: (json['requestAmount'] ?? 0).toDouble(),
      tPayFrequencyId: json['tPayFrequencyId'] ?? 0,
      numberOfMonths: json['numberOfMonths'] ?? 0,
      interestRate: (json['interestRate'] ?? 0).toDouble(),
      creditState: json['creditState'],
      quotaAmountPay: json['quotaAmountPay']?.toDouble(),
      disbursementDate: json['disbursementDate'] != null ? DateTime.parse(json['disbursementDate']) : null,
      codeCredit: json['codeCredit'],
      numberOfQuotas: json['numberOfQuotas'],
      advisorId: json['advisorId'],
      registerDate: json['registerDate'] != null ? DateTime.parse(json['registerDate']) : null,
      modificationDate: json['modificationDate'] != null ? DateTime.parse(json['modificationDate']) : null,
      userRegister: json['userRegister'] ?? '',
      state: json['state'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'personId': personId,
      'personGuaranteeId': personGuaranteeId ?? 0,
      'tCreditPurposeId': tCreditPurposeId,
      'specificationCredit': specificationCredit,
      'requestAmount': requestAmount,
      'tPayFrequencyId': tPayFrequencyId,
      'numberOfMonths': numberOfMonths,
      'interestRate': interestRate,
      'userRegister': userRegister,
    };
  }
}