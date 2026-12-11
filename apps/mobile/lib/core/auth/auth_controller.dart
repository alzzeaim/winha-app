import 'package:flutter/foundation.dart';
import 'auth_models.dart';
import 'auth_repository.dart';

class AuthController extends ChangeNotifier {
  AuthController(this._repository);

  final AuthRepository _repository;

  AuthSession? _session;
  bool _hasCompletedSplash = false;
  bool _isLoading = false;
  AuthFailureReason? _failureReason;

  AuthSession? get session => _session;
  bool get hasCompletedSplash => _hasCompletedSplash;
  bool get isLoading => _isLoading;
  AuthFailureReason? get failureReason => _failureReason;
  bool get isDemoMode => _repository.isDemoMode;
  bool get isAuthenticated => _session != null && !_session!.isExpired;

  UserRole? get currentRole => isAuthenticated ? _session!.role : null;

  void completeSplash() {
    if (_hasCompletedSplash) return;
    _hasCompletedSplash = true;
    notifyListeners();
  }

  void clearError() {
    if (_failureReason == null) return;
    _failureReason = null;
    notifyListeners();
  }

  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _failureReason = null;
    notifyListeners();

    try {
      _session = await _repository.signIn(email: email, password: password);
      _hasCompletedSplash = true;
      _isLoading = false;
      notifyListeners();
      return true;
    } on AuthFailure catch (e) {
      _failureReason = e.reason;
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (_) {
      _failureReason = AuthFailureReason.invalidCredentials;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void continueAsGuest() {
    _failureReason = null;
    _hasCompletedSplash = true;
    _session = _repository.startGuestSession();
    notifyListeners();
  }

  Future<void> signOut() async {
    _isLoading = true;
    notifyListeners();
    await _repository.signOut();
    _session = null;
    _failureReason = null;
    _isLoading = false;
    notifyListeners();
  }

  /// Validates the active session and clears expired sessions cleanly.
  bool validateActiveSession() {
    final current = _session;
    if (current == null) return false;
    if (current.isExpired) {
      _session = null;
      _failureReason = AuthFailureReason.sessionExpired;
      notifyListeners();
      return false;
    }
    return true;
  }

  /// Test helper / QA trigger to verify expired-session handling end-to-end.
  void expireSessionForCheck() {
    if (_session == null) return;
    _session = _session!.copyWith(
      expiresAt: DateTime.now().subtract(const Duration(seconds: 5)),
    );
    validateActiveSession();
  }
}
