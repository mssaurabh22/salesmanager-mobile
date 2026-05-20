import 'package:dio/dio.dart';
import 'package:sales_manager_flutter/src/core/errors/api_exception.dart';
import 'package:sales_manager_flutter/src/core/models/api_response.dart';
import 'package:sales_manager_flutter/src/core/models/session_models.dart';
import 'dart:convert';

class AuthRepository {
  AuthRepository(this._dio);

  final Dio _dio;

  Future<SessionUser> login({
    required String email,
    required String password,
  }) async {
    try {
      final Response<dynamic> response = await _dio.post<dynamic>(
        '/api/auth/login',
        data: <String, dynamic>{
          'email': email,
          'password': password,
        },
      );

      final ApiResponse<Map<String, dynamic>> envelope = ApiResponse<Map<String, dynamic>>.fromJson(
        response.data as Map<String, dynamic>,
        (dynamic value) => value as Map<String, dynamic>,
      );

      final Map<String, dynamic> data = envelope.data;
      final String accessToken = data['accessToken'] as String? ?? '';
      final Map<String, dynamic> claims = _decodeJwt(accessToken);
      final String roleValue = claims['role'] as String? ?? 'EMPLOYEE';
      final int userId = (claims['userId'] as num?)?.toInt() ?? 0;
      final String subjectEmail = claims['sub'] as String? ?? email;

      return SessionUser(
        userId: userId,
        email: subjectEmail,
        role: roleValue.toUpperCase() == 'ADMIN' ? UserRole.admin : UserRole.employee,
        accessToken: accessToken,
        refreshToken: data['refreshToken'] as String? ?? '',
      );
    } on DioException catch (error) {
      throw ApiException(_extractMessage(error.response?.data) ?? 'Login failed');
    }
  }

  Map<String, dynamic> _decodeJwt(String token) {
    final List<String> parts = token.split('.');
    if (parts.length != 3) {
      throw ApiException('Invalid access token received from server');
    }

    final String normalized = base64Url.normalize(parts[1]);
    final String payload = utf8.decode(base64Url.decode(normalized));
    return jsonDecode(payload) as Map<String, dynamic>;
  }

  String? _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      if (data['message'] is String) {
        return data['message'] as String;
      }
      if (data['error'] is Map<String, dynamic> && data['error']['message'] is String) {
        return data['error']['message'] as String;
      }
      if (data['data'] is Map<String, dynamic> && data['data']['message'] is String) {
        return data['data']['message'] as String;
      }
    }
    return null;
  }
}
