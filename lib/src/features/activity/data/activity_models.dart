class ActivityResponse {
  const ActivityResponse({
    required this.id,
    required this.leadId,
    required this.type,
    required this.notes,
    required this.createdAt,
  });

  final int id;
  final int leadId;
  final String type;
  final String notes;
  final String createdAt;

  factory ActivityResponse.fromJson(Map<String, dynamic> json) {
    return ActivityResponse(
      id: (json['id'] as num?)?.toInt() ?? 0,
      leadId: (json['leadId'] as num?)?.toInt() ?? 0,
      type: json['type'] as String? ?? 'NOTE',
      notes: json['notes'] as String? ?? '',
      createdAt: json['createdAt'] as String? ?? '',
    );
  }
}
