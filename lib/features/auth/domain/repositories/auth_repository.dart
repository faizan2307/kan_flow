/// Domain contract for authentication.
/// - Returns `Either<Failure, T>` — no raw exceptions leak to the domain.
/// - Returns `UserEntity` — never Firebase's `User`.
/// - `authStateChanges` is the reactive backbone of the whole app.
library;

import 'package:dartz/dartz.dart';
import 'package:kan_flow/features/auth/domain/entities/user_entity.dart';

import '../../../../core/error/failures.dart';
import '../value_objects/auth_value_objects.dart';

abstract class AuthRepository {
  /// Reactive auth state. Emits:
  /// - Right(UserEntity) when signed in
  /// - Right(null)       when signed out
  /// - Left(Failure)     if resolving the user profile fails
  ///
  /// Stays open for the app's lifetime. The AuthBloc subscribes on startup;
  /// go_router redirects based on what this emits.

  Stream<Either<Failure, UserEntity?>> get authStateChanges;

  /// One-time check of the current user (e.g. for a splash gate).
  Future<Either<Failure, UserEntity?>> getCurrentUser();

  /// Email/password sign-in.
  /// Left: UserNotFoundFailure | WrongPasswordFailure | UserDisabledFailure
  ///       | NetworkFailure
  Future<Either<Failure, UserEntity>> signInWithEmail({
    required Email email,
    required Password pass,
  });

  /// Register a new account. Creates the Firestore /users/{uid} profile doc.
  /// Left: EmailAlreadyInUseFailure | WeakPasswordFailure | NetworkFailure
  Future<Either<Failure, UserEntity>> signUpWithEmail({
    required Email email,
    required Password password,
    required String name,
  });

  /// Google OAuth sign-in (new or returning user).
  /// Left: AuthenticationFailure (e.g. user cancels) | NetworkFailure
  Future<Either<Failure, UserEntity>> signInWithGoogle();

  /// Sign out the current user. Unit == void in dartz.
  Future<Either<Failure, Unit>> signOut();

  /// Send a password-reset email.
  /// Left: UserNotFoundFailure | NetworkFailure
  Future<Either<Failure, Unit>> sendPasswordResetEmail({
    required Email email,
  });

  /// Persist the device FCM token on the user's profile so we can target
  /// push notifications later. Called after login and on token refresh.
  Future<Either<Failure, Unit>> updateFcmToken({
    required String userId,
    required String token,
  });
}
