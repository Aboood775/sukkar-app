// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The current user, kept in sync with the auth state. `null` = signed out.

@ProviderFor(CurrentUser)
final currentUserProvider = CurrentUserProvider._();

/// The current user, kept in sync with the auth state. `null` = signed out.
final class CurrentUserProvider
    extends $NotifierProvider<CurrentUser, AppUser?> {
  /// The current user, kept in sync with the auth state. `null` = signed out.
  CurrentUserProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentUserProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentUserHash();

  @$internal
  @override
  CurrentUser create() => CurrentUser();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppUser? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppUser?>(value),
    );
  }
}

String _$currentUserHash() => r'd2049abadc547ca6cf175a5089bb1b4247630d17';

/// The current user, kept in sync with the auth state. `null` = signed out.

abstract class _$CurrentUser extends $Notifier<AppUser?> {
  AppUser? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AppUser?, AppUser?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AppUser?, AppUser?>,
              AppUser?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// True only for a real (email) account; guest sessions don't count.

@ProviderFor(isSignedIn)
final isSignedInProvider = IsSignedInProvider._();

/// True only for a real (email) account; guest sessions don't count.

final class IsSignedInProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// True only for a real (email) account; guest sessions don't count.
  IsSignedInProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isSignedInProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isSignedInHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return isSignedIn(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isSignedInHash() => r'5ea3489f5cb11867fdf5a2927fadb93292f6bba3';

/// Sign in / sign up / sign out actions with loading and error state.
/// `AsyncData(null)` = idle, `AsyncData(confirmationSent)` = waiting for the
/// email link.

@ProviderFor(AuthController)
final authControllerProvider = AuthControllerProvider._();

/// Sign in / sign up / sign out actions with loading and error state.
/// `AsyncData(null)` = idle, `AsyncData(confirmationSent)` = waiting for the
/// email link.
final class AuthControllerProvider
    extends $AsyncNotifierProvider<AuthController, SignUpResult?> {
  /// Sign in / sign up / sign out actions with loading and error state.
  /// `AsyncData(null)` = idle, `AsyncData(confirmationSent)` = waiting for the
  /// email link.
  AuthControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authControllerHash();

  @$internal
  @override
  AuthController create() => AuthController();
}

String _$authControllerHash() => r'4a13530a5f3123e3e68528c3adbb2829a5e86c98';

/// Sign in / sign up / sign out actions with loading and error state.
/// `AsyncData(null)` = idle, `AsyncData(confirmationSent)` = waiting for the
/// email link.

abstract class _$AuthController extends $AsyncNotifier<SignUpResult?> {
  FutureOr<SignUpResult?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<SignUpResult?>, SignUpResult?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<SignUpResult?>, SignUpResult?>,
              AsyncValue<SignUpResult?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
