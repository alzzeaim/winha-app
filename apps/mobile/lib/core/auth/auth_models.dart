enum UserRole {
  guest,
  customer,
  merchant,
  admin,
}

class AuthSession {
  final String userId;
  final String displayNameAr;
  final String displayNameEn;
  final String email;
  final UserRole role;
  final bool isDemoSession;
  final DateTime expiresAt;

  const AuthSession({
    required this.userId,
    required this.displayNameAr,
    required this.displayNameEn,
    required this.email,
    required this.role,
    required this.isDemoSession,
    required this.expiresAt,
  });

  bool get isGuest => role == UserRole.guest;
  bool get isExpired => DateTime.now().isAfter(expiresAt);

  AuthSession copyWith({DateTime? expiresAt}) {
    return AuthSession(
      userId: userId,
      displayNameAr: displayNameAr,
      displayNameEn: displayNameEn,
      email: email,
      role: role,
      isDemoSession: isDemoSession,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}

enum AuthFailureReason {
  invalidCredentials,
  adminRestrictedToWeb,
  sessionExpired,
}

class AuthFailure implements Exception {
  final AuthFailureReason reason;
  const AuthFailure(this.reason);
}
