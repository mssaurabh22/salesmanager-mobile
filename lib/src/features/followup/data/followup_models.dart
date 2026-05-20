class FollowUpResponse {
  const FollowUpResponse({
    required this.id,
    required this.leadId,
    required this.followUpTime,
    required this.status,
  });

  final int id;
  final int leadId;
  final String followUpTime;
  final String status;

  factory FollowUpResponse.fromJson(Map<String, dynamic> json) {
    return FollowUpResponse(
      id: (json['id'] as num?)?.toInt() ?? 0,
      leadId: (json['leadId'] as num?)?.toInt() ?? 0,
      followUpTime: json['followUpTime'] as String? ?? '',
      status: json['status'] as String? ?? 'PENDING',
    );
  }
}
