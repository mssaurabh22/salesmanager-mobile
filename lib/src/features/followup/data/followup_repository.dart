import 'package:dio/dio.dart';
import 'package:sales_manager_flutter/src/core/errors/api_exception.dart';
import 'package:sales_manager_flutter/src/core/models/api_response.dart';
import 'package:sales_manager_flutter/src/features/followup/data/followup_models.dart';

class FollowUpRepository {
  FollowUpRepository(this._dio);

  final Dio _dio;

  Future<List<FollowUpResponse>> fetchToday() async {
    try {
      final Response<dynamic> response = await _dio.get<dynamic>('/api/followups/today');
      final ApiResponse<List<dynamic>> envelope = ApiResponse<List<dynamic>>.fromJson(
        response.data as Map<String, dynamic>,
        (dynamic value) => value as List<dynamic>,
      );
      return envelope.data
          .map((dynamic item) => FollowUpResponse.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (error) {
      throw ApiException(_extractMessage(error.response?.data) ?? 'Unable to fetch today follow-ups');
    }
  }

  Future<List<FollowUpResponse>> fetchMissed() async {
    try {
      final Response<dynamic> response = await _dio.get<dynamic>('/api/followups/missed');
      final ApiResponse<List<dynamic>> envelope = ApiResponse<List<dynamic>>.fromJson(
        response.data as Map<String, dynamic>,
        (dynamic value) => value as List<dynamic>,
      );
      return envelope.data
          .map((dynamic item) => FollowUpResponse.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (error) {
      throw ApiException(_extractMessage(error.response?.data) ?? 'Unable to fetch missed follow-ups');
    }
  }

  Future<FollowUpResponse> createFollowUp({
    required int leadId,
    required String followUpTime,
  }) async {
    try {
      final Response<dynamic> response = await _dio.post<dynamic>(
        '/api/followups',
        data: <String, dynamic>{
          'leadId': leadId,
          'followUpTime': followUpTime,
        },
      );
      final ApiResponse<Map<String, dynamic>> envelope = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data as Map<String, dynamic>,
        (dynamic value) => value as Map<String, dynamic>,
      );
      return FollowUpResponse.fromJson(envelope.data);
    } on DioException catch (error) {
      throw ApiException(_extractMessage(error.response?.data) ?? 'Unable to create follow-up');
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
