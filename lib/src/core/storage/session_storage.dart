import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:sales_manager_flutter/src/core/models/session_models.dart';

class SessionStorage {
  static const String _key = 'session_user';

  Future<void> save(SessionUser user) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      _key,
      jsonEncode(
        <String, dynamic>{
          'userId': user.userId,
          'email': user.email,
          'role': user.role.name,
          'accessToken': user.accessToken,
          'refreshToken': user.refreshToken,
        },
      ),
    );
  }

  Future<SessionUser?> load() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    final String? raw = preferences.getString(_key);
    if (raw == null || raw.isEmpty) {
      return null;
    }

    final Map<String, dynamic> json = jsonDecode(raw) as Map<String, dynamic>;
    return SessionUser(
      userId: (json['userId'] as num?)?.toInt() ?? 0,
      email: json['email'] as String? ?? '',
      role: (json['role'] as String? ?? 'employee').toLowerCase() == 'admin' ? UserRole.admin : UserRole.employee,
      accessToken: json['accessToken'] as String? ?? '',
      refreshToken: json['refreshToken'] as String? ?? '',
    );
  }

  Future<void> clear() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.remove(_key);
  }
}
