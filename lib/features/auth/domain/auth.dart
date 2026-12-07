/// The signed-in person as the app sees them.
class AppUser {
  const AppUser({required this.id, this.email, this.isAnonymous = false});

  final String id;
  final String? email;

  /// Leftover guest session from before email accounts existed.
  final bool isAnonymous;

  @override
  bool operator ==(Object other) =>
      other is AppUser && other.id == id && other.email == email && other.isAnonymous == isAnonymous;

  @override
  int get hashCode => Object.hash(id, email, isAnonymous);
}

enum AuthFailure {
  invalidCredentials,
  emailNotConfirmed,
  emailTaken,
  weakPassword,
  invalidEmail,
  rateLimited,
  network,
  unknown,
}

class AuthFailureException implements Exception {
  const AuthFailureException(this.failure, [this.details]);

  final AuthFailure failure;
  final Object? details;

  @override
  String toString() => 'AuthFailureException($failure, $details)';
}

/// Result of a sign-up: either signed in right away, or an email
/// confirmation link was sent first.
enum SignUpResult { signedIn, confirmationSent }

abstract interface class AuthRepository {
  AppUser? get currentUser;

  /// Emits the current user now and on every change.
  Stream<AppUser?> watchUser();

  Future<void> signIn({required String email, required String password});

  Future<SignUpResult> signUp({
    required String email,
    required String password,
    required String fullName,
    String? phone,
  });

  Future<void> resendConfirmation(String email);

  Future<void> signOut();
}
