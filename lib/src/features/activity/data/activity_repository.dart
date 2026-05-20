import 'package:dio/dio.dart';
import 'package:sales_manager_flutter/src/core/errors/api_exception.dart';
import 'package:sales_manager_flutter/src/core/models/api_response.dart';
import 'package:sales_manager_flutter/src/features/activity/data/activity_models.dart';

class ActivityRepository {
  ActivityRepository(this._dio);

  final Dio _dio;

  Future<List<ActivityResponse>> fetchMyActivities() async {
    try {
      final Response<dynamic> response = await _dio.get<dynamic>('/api/activities/user');
      final ApiResponse<List<dynamic>> envelope = ApiResponse<List<dynamic>>.fromJson(
        response.data as Map<String, dynamic>,
        (dynamic value) => value as List<dynamic>,
      );
      return envelope.data
          .map((dynamic item) => ActivityResponse.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (error) {
      throw ApiException(_extractMessage(error.response?.data) ?? 'Unable to fetch activities');
    }
  }

  Future<ActivityResponse> createActivity({
    required int leadId,
    required String type,
    required String notes,
    double? gpsLat,
    double? gpsLong,
  }) async {
    try {
      final Response<dynamic> response = await _dio.post<dynamic>(
        '/api/activities',
        data: <String, dynamic>{
          'leadId': leadId,
          'type': type,
          'notes': notes,
          'gpsLat': gpsLat,
          'gpsLong': gpsLong,
        },
      );
      final ApiResponse<Map<String, dynamic>> envelope = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data as Map<String, dynamic>,
        (dynamic value) => value as Map<String, dynamic>,
      );
      return ActivityResponse.fromJson(envelope.data);
    } on DioException catch (error) {
      throw ApiException(_extractMessage(error.response?.data) ?? 'Unable to create activity');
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
