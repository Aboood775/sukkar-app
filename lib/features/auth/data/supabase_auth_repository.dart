import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/constants/app_config.dart';
import '../../../core/supabase/supabase_provider.dart';
import '../domain/auth.dart';

part 'supabase_auth_repository.g.dart';

class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this._client);

  final SupabaseClient _client;

  GoTrueClient get _auth => _client.auth;

  static AppUser? _map(User? user) =>
      user == null ? null : AppUser(id: user.id, email: user.email, isAnonymous: user.isAnonymous);

  @override
  AppUser? get currentUser => _map(_auth.currentUser);

  @override
  Stream<AppUser?> watchUser() async* {
    yield currentUser;
    yield* _auth.onAuthStateChange.map((state) => _map(state.session?.user));
  }

  @override
  Future<void> signIn({required String email, required String password}) =>
      _guard(() => _auth.signInWithPassword(email: email.trim(), password: password));

  @override
  Future<SignUpResult> signUp({
    required String email,
    required String password,
    required String fullName,
    String? phone,
  }) =>
      _guard(() async {
        // A guest (anonymous) session from an older build must not linger.
        if (_auth.currentUser?.isAnonymous ?? false) await _auth.signOut();
        final response = await _auth.signUp(
          email: email.trim(),
          password: password,
          emailRedirectTo: AppConfig.authRedirectUrl,
          data: {
            'full_name': fullName.trim(),
            if (phone != null && phone.trim().isNotEmpty) 'phone': phone.trim(),
          },
        );
        // With email confirmation on, an existing address comes back as a
        // user without identities instead of an error.
        if (response.user?.identities?.isEmpty ?? false) {
          throw const AuthFailureException(AuthFailure.emailTaken);
        }
        return response.session == null ? SignUpResult.confirmationSent : SignUpResult.signedIn;
      });

  @override
  Future<void> resendConfirmation(String email) => _guard(
        () => _auth.resend(type: OtpType.signup, email: email.trim(), emailRedirectTo: AppConfig.authRedirectUrl),
      );

  @override
  Future<void> signOut() => _guard(_auth.signOut);

  Future<T> _guard<T>(Future<T> Function() run) async {
    try {
      return await run();
    } on AuthFailureException {
      rethrow;
    } on AuthException catch (e) {
      throw AuthFailureException(_mapAuth(e), e);
    }
  }

  static AuthFailure _mapAuth(AuthException e) {
    final code = e.code ?? '';
    final message = e.message.toLowerCase();
    if (e is AuthRetryableFetchException) return AuthFailure.network;
    if (e is AuthWeakPasswordException || code == 'weak_password') return AuthFailure.weakPassword;
    return switch (code) {
      'invalid_credentials' => AuthFailure.invalidCredentials,
      'email_not_confirmed' => AuthFailure.emailNotConfirmed,
      'user_already_exists' || 'email_exists' => AuthFailure.emailTaken,
      'email_address_invalid' || 'validation_failed' => AuthFailure.invalidEmail,
      'over_email_send_rate_limit' || 'over_request_rate_limit' => AuthFailure.rateLimited,
      _ when message.contains('invalid login') => AuthFailure.invalidCredentials,
      _ when message.contains('not confirmed') => AuthFailure.emailNotConfirmed,
      _ when message.contains('rate limit') => AuthFailure.rateLimited,
      _ => AuthFailure.unknown,
    };
  }
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) => SupabaseAuthRepository(ref.watch(supabaseClientProvider));
