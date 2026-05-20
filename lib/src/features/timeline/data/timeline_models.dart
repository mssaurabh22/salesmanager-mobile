class TimelineEvent {
  const TimelineEvent({
    required this.id,
    required this.leadId,
    required this.userId,
    required this.action,
    required this.description,
    required this.timestamp,
  });

  final int id;
  final int leadId;
  final int userId;
  final String action;
  final String description;
  final String timestamp;

  factory TimelineEvent.fromJson(Map<String, dynamic> json) {
    return TimelineEvent(
      id: (json['id'] as num?)?.toInt() ?? 0,
      leadId: (json['leadId'] as num?)?.toInt() ?? 0,
      userId: (json['userId'] as num?)?.toInt() ?? 0,
      action: json['action'] as String? ?? '',
      description: json['description'] as String? ?? '',
      timestamp: json['timestamp'] as String? ?? '',
    );
  }
}
