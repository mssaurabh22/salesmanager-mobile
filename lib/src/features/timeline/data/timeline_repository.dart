import 'package:dio/dio.dart';
import 'package:sales_manager_flutter/src/core/errors/api_exception.dart';
import 'package:sales_manager_flutter/src/core/models/api_response.dart';
import 'package:sales_manager_flutter/src/features/timeline/data/timeline_models.dart';

class TimelineRepository {
  TimelineRepository(this._dio);

  final Dio _dio;

  Future<List<TimelineEvent>> fetchLeadTimeline(int leadId) async {
    try {
      final Response<dynamic> response = await _dio.get<dynamic>('/api/timeline/lead/$leadId');
      final ApiResponse<List<dynamic>> envelope = ApiResponse<List<dynamic>>.fromJson(
        response.data as Map<String, dynamic>,
        (dynamic value) => value as List<dynamic>,
      );
      return envelope.data
          .map((dynamic item) => TimelineEvent.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (error) {
      throw ApiException(_extractMessage(error.response?.data) ?? 'Unable to fetch timeline');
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
