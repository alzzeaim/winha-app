import 'auth_models.dart';

/// Decoupled authentication contract so a real auth backend can replace
/// the local preview provider without changing UI screens.
abstract class AuthRepository {
  bool get isDemoMode;

  Future<AuthSession> signIn({
    required String email,
    required String password,
  });

  AuthSession startGuestSession();

  Future<void> signOut();
}

class _DemoCredentialRecord {
  final String userId;
  final String email;
  final String passcode;
  final String displayNameAr;
  final String displayNameEn;
  final UserRole role;

  const _DemoCredentialRecord({
    required this.userId,
    required this.email,
    required this.passcode,
    required this.displayNameAr,
    required this.displayNameEn,
    required this.role,
  });
}

/// Local development/preview authentication repository.
/// Strictly isolated from real authentication errors and secrets.
class LocalDemoAuthRepository implements AuthRepository {
  LocalDemoAuthRepository({
    this.simulatedDelay = const Duration(milliseconds: 350),
  });

  final Duration simulatedDelay;

  @override
  bool get isDemoMode => true;

  // Fictional local-only preview credentials documented in README.md.
  static const List<_DemoCredentialRecord> _accounts = [
    _DemoCredentialRecord(
      userId: 'cust-101',
      email: 'customer@winha.demo',
      passcode: 'Winha123!',
      displayNameAr: 'سارة العتيبي',
      displayNameEn: 'Sara Al-Otaibi',
      role: UserRole.customer,
    ),
    _DemoCredentialRecord(
      userId: 'merch-201',
      email: 'merchant@winha.demo',
      passcode: 'Winha123!',
      displayNameAr: 'محمصة نجد المختصة',
      displayNameEn: 'Najd Specialty Roastery',
      role: UserRole.merchant,
    ),
    _DemoCredentialRecord(
      userId: 'admin-001',
      email: 'admin@winha.demo',
      passcode: 'Winha123!',
      displayNameAr: 'مشرف وينها',
      displayNameEn: 'Winha Admin',
      role: UserRole.admin,
    ),
  ];

  @override
  Future<AuthSession> signIn({
    required String email,
    required String password,
  }) async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }

    final normalized = email.trim().toLowerCase();
    final match = _accounts.cast<_DemoCredentialRecord?>().firstWhere(
      (account) =>
          account != null &&
          account.email == normalized &&
          account.passcode == password,
      orElse: () => null,
    );

    if (match == null) {
      throw const AuthFailure(AuthFailureReason.invalidCredentials);
    }

    if (match.role == UserRole.admin) {
      throw const AuthFailure(AuthFailureReason.adminRestrictedToWeb);
    }

    return AuthSession(
      userId: match.userId,
      displayNameAr: match.displayNameAr,
      displayNameEn: match.displayNameEn,
      email: match.email,
      role: match.role,
      isDemoSession: true,
      expiresAt: DateTime.now().add(const Duration(hours: 4)),
    );
  }

  @override
  AuthSession startGuestSession() {
    return AuthSession(
      userId: 'guest',
      displayNameAr: 'زائر',
      displayNameEn: 'Guest',
      email: '',
      role: UserRole.guest,
      isDemoSession: true,
      expiresAt: DateTime.now().add(const Duration(hours: 2)),
    );
  }

  @override
  Future<void> signOut() async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(const Duration(milliseconds: 120));
    }
  }
}
