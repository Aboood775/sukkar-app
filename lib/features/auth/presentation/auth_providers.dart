import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/supabase_auth_repository.dart';
import '../domain/auth.dart';

part 'auth_providers.g.dart';

/// The current user, kept in sync with the auth state. `null` = signed out.
@Riverpod(keepAlive: true)
class CurrentUser extends _$CurrentUser {
  @override
  AppUser? build() {
    final repo = ref.watch(authRepositoryProvider);
    final sub = repo.watchUser().listen((user) => state = user);
    ref.onDispose(sub.cancel);
    return repo.currentUser;
  }
}

/// True only for a real (email) account; guest sessions don't count.
@Riverpod(keepAlive: true)
bool isSignedIn(Ref ref) {
  final user = ref.watch(currentUserProvider);
  return user != null && !user.isAnonymous;
}

enum AuthMode { signIn, signUp }

/// Sign in / sign up / sign out actions with loading and error state.
/// `AsyncData(null)` = idle, `AsyncData(confirmationSent)` = waiting for the
/// email link.
@riverpod
class AuthController extends _$AuthController {
  @override
  FutureOr<SignUpResult?> build() => null;

  Future<bool> signIn({required String email, required String password}) => _run(() async {
        await ref.read(authRepositoryProvider).signIn(email: email, password: password);
        return SignUpResult.signedIn;
      });

  Future<bool> signUp({
    required String email,
    required String password,
    required String fullName,
    String? phone,
  }) =>
      _run(() => ref
          .read(authRepositoryProvider)
          .signUp(email: email, password: password, fullName: fullName, phone: phone));

  Future<bool> resend(String email) => _run(() async {
        await ref.read(authRepositoryProvider).resendConfirmation(email);
        return SignUpResult.confirmationSent;
      });

  Future<void> signOut() async {
    await ref.read(authRepositoryProvider).signOut();
  }

  void reset() => state = const AsyncData(null);

  Future<bool> _run(Future<SignUpResult> Function() action) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(action);
    if (!ref.mounted) return false;
    state = result;
    return result.hasValue;
  }
}
