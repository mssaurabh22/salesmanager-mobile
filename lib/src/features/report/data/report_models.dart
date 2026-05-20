class EmployeePerformanceReport {
  const EmployeePerformanceReport({
    required this.employeeId,
    required this.leadsHandled,
    required this.activitiesCount,
    required this.conversionRate,
  });

  final int employeeId;
  final int leadsHandled;
  final int activitiesCount;
  final double conversionRate;

  factory EmployeePerformanceReport.fromJson(Map<String, dynamic> json) {
    return EmployeePerformanceReport(
      employeeId: (json['employeeId'] as num?)?.toInt() ?? 0,
      leadsHandled: (json['leadsHandled'] as num?)?.toInt() ?? 0,
      activitiesCount: (json['activitiesCount'] as num?)?.toInt() ?? 0,
      conversionRate: (json['conversionRate'] as num?)?.toDouble() ?? 0,
    );
  }
}
