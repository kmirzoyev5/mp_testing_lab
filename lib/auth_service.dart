/// Authentication service interface for mocking
abstract class AuthService {
  Future<AuthResult> signIn(String email, String password);
}

/// Authentication result model
class AuthResult {
  final bool success;
  final String? errorMessage;
  final String? userId;

  AuthResult.success(this.userId)
      : success = true,
        errorMessage = null;

  AuthResult.failure(this.errorMessage)
      : success = false,
        userId = null;
}

/// Authentication logic class that depends on AuthService
class AuthLogic {
  final AuthService authService;

  AuthLogic(this.authService);

  Future<AuthResult> login(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      return AuthResult.failure('Email and password are required');
    }

    try {
      return await authService.signIn(email, password);
    } catch (e) {
      return AuthResult.failure('An error occurred: $e');
    }
  }
}

