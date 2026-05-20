class EmployeeDashboard {
  const EmployeeDashboard({
    required this.todayFollowUps,
    required this.missedFollowUps,
    required this.totalLeads,
    required this.activitiesToday,
  });

  final int todayFollowUps;
  final int missedFollowUps;
  final int totalLeads;
  final int activitiesToday;

  factory EmployeeDashboard.fromJson(Map<String, dynamic> json) {
    return EmployeeDashboard(
      todayFollowUps: (json['todayFollowUps'] as num?)?.toInt() ?? 0,
      missedFollowUps: (json['missedFollowUps'] as num?)?.toInt() ?? 0,
      totalLeads: (json['totalLeads'] as num?)?.toInt() ?? 0,
      activitiesToday: (json['activitiesToday'] as num?)?.toInt() ?? 0,
    );
  }
}

class OwnerDashboard {
  const OwnerDashboard({
    required this.totalLeads,
    required this.hotLeads,
    required this.warmLeads,
    required this.coldLeads,
    required this.revenueForecast,
    required this.employeePerformance,
  });

  final int totalLeads;
  final int hotLeads;
  final int warmLeads;
  final int coldLeads;
  final double revenueForecast;
  final List<EmployeeActivitySummary> employeePerformance;

  factory OwnerDashboard.fromJson(Map<String, dynamic> json) {
    final List<dynamic> items = json['employeePerformance'] as List<dynamic>? ?? <dynamic>[];
    return OwnerDashboard(
      totalLeads: (json['totalLeads'] as num?)?.toInt() ?? 0,
      hotLeads: (json['hotLeads'] as num?)?.toInt() ?? 0,
      warmLeads: (json['warmLeads'] as num?)?.toInt() ?? 0,
      coldLeads: (json['coldLeads'] as num?)?.toInt() ?? 0,
      revenueForecast: (json['revenueForecast'] as num?)?.toDouble() ?? 0,
      employeePerformance: items
          .map((dynamic item) => EmployeeActivitySummary.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
}

class EmployeeActivitySummary {
  const EmployeeActivitySummary({
    required this.employeeId,
    required this.activitiesToday,
  });

  final int employeeId;
  final int activitiesToday;

  factory EmployeeActivitySummary.fromJson(Map<String, dynamic> json) {
    return EmployeeActivitySummary(
      employeeId: (json['employeeId'] as num?)?.toInt() ?? 0,
      activitiesToday: (json['activitiesToday'] as num?)?.toInt() ?? 0,
    );
  }
}
