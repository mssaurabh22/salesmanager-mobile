enum UserRole {
  admin,
  employee,
}

class SessionUser {
  const SessionUser({
    required this.userId,
    required this.email,
    required this.role,
    required this.accessToken,
    required this.refreshToken,
  });

  final int userId;
  final String email;
  final UserRole role;
  final String accessToken;
  final String refreshToken;

  SessionUser copyWith({
    int? userId,
    String? email,
    UserRole? role,
    String? accessToken,
    String? refreshToken,
  }) {
    return SessionUser(
      userId: userId ?? this.userId,
      email: email ?? this.email,
      role: role ?? this.role,
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
    );
  }
}
