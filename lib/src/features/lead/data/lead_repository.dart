import 'package:dio/dio.dart';
import 'package:sales_manager_flutter/src/core/errors/api_exception.dart';
import 'package:sales_manager_flutter/src/core/models/api_response.dart';
import 'package:sales_manager_flutter/src/features/lead/data/lead_models.dart';

class LeadRepository {
  LeadRepository(this._dio);

  final Dio _dio;

  Future<List<LeadResponse>> fetchLeads() async {
    try {
      final Response<dynamic> response = await _dio.post<dynamic>(
        '/api/leads/search',
        data: <String, dynamic>{
          'page': 0,
          'size': 20,
          'sortBy': 'createdAt',
          'sortDirection': 'DESC',
        },
      );
      final ApiResponse<Map<String, dynamic>> envelope = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data as Map<String, dynamic>,
        (dynamic value) => value as Map<String, dynamic>,
      );
      final List<dynamic> content = envelope.data['content'] as List<dynamic>? ?? <dynamic>[];
      return content
          .map((dynamic item) => LeadResponse.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (error) {
      throw ApiException(_extractMessage(error.response?.data) ?? 'Unable to fetch leads');
    }
  }

  Future<LeadResponse> createLead({
    required String customerName,
    required String contactNumber,
    String? businessName,
    String? email,
    double? expectedValue,
  }) async {
    try {
      final Response<dynamic> response = await _dio.post<dynamic>(
        '/api/leads',
        data: <String, dynamic>{
          'customerName': customerName,
          'businessName': businessName,
          'contactNumber': contactNumber,
          'email': email,
          'expectedValue': expectedValue,
        },
      );
      final ApiResponse<Map<String, dynamic>> envelope = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data as Map<String, dynamic>,
        (dynamic value) => value as Map<String, dynamic>,
      );
      return LeadResponse.fromJson(envelope.data);
    } on DioException catch (error) {
      throw ApiException(_extractMessage(error.response?.data) ?? 'Unable to create lead');
    }
  }

  Future<List<LeadResponse>> reassignLeads({
    required List<int> leadIds,
    required int assignedTo,
  }) async {
    try {
      final Response<dynamic> response = await _dio.put<dynamic>(
        '/api/leads/reassign',
        data: <String, dynamic>{
          'leadIds': leadIds,
          'assignedTo': assignedTo,
        },
      );
      final ApiResponse<List<dynamic>> envelope = ApiResponse<List<dynamic>>.fromJson(
        response.data as Map<String, dynamic>,
        (dynamic value) => value as List<dynamic>,
      );
      return envelope.data
          .map((dynamic item) => LeadResponse.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (error) {
      throw ApiException(_extractMessage(error.response?.data) ?? 'Unable to reassign leads');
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
