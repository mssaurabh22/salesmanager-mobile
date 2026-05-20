import 'package:dio/dio.dart';
import 'package:sales_manager_flutter/src/core/errors/api_exception.dart';
import 'package:sales_manager_flutter/src/core/models/api_response.dart';
import 'package:sales_manager_flutter/src/features/dashboard/data/dashboard_models.dart';

class DashboardRepository {
  DashboardRepository(this._dio);

  final Dio _dio;

  Future<EmployeeDashboard> fetchEmployeeDashboard() async {
    try {
      final Response<dynamic> response = await _dio.get<dynamic>('/api/dashboard/employee');
      final ApiResponse<Map<String, dynamic>> envelope = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data as Map<String, dynamic>,
        (dynamic value) => value as Map<String, dynamic>,
      );
      return EmployeeDashboard.fromJson(envelope.data);
    } on DioException catch (error) {
      throw ApiException(_extractMessage(error.response?.data) ?? 'Unable to fetch employee dashboard');
    }
  }

  Future<OwnerDashboard> fetchOwnerDashboard() async {
    try {
      final Response<dynamic> response = await _dio.get<dynamic>('/api/dashboard/owner');
      final ApiResponse<Map<String, dynamic>> envelope = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data as Map<String, dynamic>,
        (dynamic value) => value as Map<String, dynamic>,
      );
      return OwnerDashboard.fromJson(envelope.data);
    } on DioException catch (error) {
      throw ApiException(_extractMessage(error.response?.data) ?? 'Unable to fetch owner dashboard');
    }
  }

  String? _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      if (data['message'] is String) {
        return data['message'] as String;
      }
      if (data['data'] is Map<String, dynamic> && data['data']['message'] is String) {
        return data['data']['message'] as String;
      }
    }
    return null;
  }
}
