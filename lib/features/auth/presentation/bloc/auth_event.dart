import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/user_entity.dart';

part "auth_event.freezed.dart";

@freezed
sealed class AuthEvent with _$AuthEvent {
  /// Fired once at startup: start listening to the auth-state stream.
  const factory AuthEvent.authStarted() = AuthStarted;

  /// Internal event the BLoC adds to itself when the auth stream emits.
  /// Keeps stream handling inside the BLoC's event pipeline (testable,
  /// serialized through the same queue as user actions).
  const factory AuthEvent.authStateChanged(UserEntity? user) = AuthStateChanged;

  const factory AuthEvent.signInRequested({
    required String email,
    required String password,
  }) = LoginEvent;

  /// User tapped "Create account".
  const factory AuthEvent.signUpRequested({
    required String name,
    required String email,
    required String password,
  }) = AuthSignUpRequested;

  /// User tapped "Continue with Google".
  const factory AuthEvent.googleSignInRequested() = AuthGoogleSignInRequested;

  /// User tapped "Sign out".
  const factory AuthEvent.signOutRequested() = AuthSignOutRequested;
}
