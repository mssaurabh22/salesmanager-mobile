class LeadResponse {
  const LeadResponse({
    required this.id,
    required this.customerName,
    required this.businessName,
    required this.stage,
    required this.weightage,
    required this.temperature,
    required this.expectedValue,
  });

  final int id;
  final String customerName;
  final String businessName;
  final String stage;
  final int weightage;
  final String temperature;
  final double expectedValue;

  factory LeadResponse.fromJson(Map<String, dynamic> json) {
    return LeadResponse(
      id: (json['id'] as num?)?.toInt() ?? 0,
      customerName: json['customerName'] as String? ?? '',
      businessName: json['businessName'] as String? ?? '',
      stage: json['stage'] as String? ?? 'SUSPECT',
      weightage: (json['weightage'] as num?)?.toInt() ?? 0,
      temperature: json['temperature'] as String? ?? 'COLD',
      expectedValue: (json['expectedValue'] as num?)?.toDouble() ?? 0,
    );
  }
}
