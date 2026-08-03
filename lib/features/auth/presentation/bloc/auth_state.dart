import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kan_flow/features/auth/domain/entities/user_entity.dart';

part 'auth_state.freezed.dart';
/// All possible auth states as a sealed union.
///
/// Sealed (Freezed 3.x) gives exhaustive `switch` in the UI:
///   switch (state) {
///     AuthInitial()        => ...,
///     AuthLoading()        => ...,
///     Authenticated()      => ...,
///     Unauthenticated()    => ...,
///     AuthError()          => ...,
///   }
/// The compiler forces you to handle every case — no missed states.

@freezed
sealed class AuthState with _$AuthState{
  /// App just started; we haven't resolved auth yet.
  const factory AuthState.initial()                          = AuthInitial;

  /// A request is in flight (sign in / sign up / google).
  /// Carried so buttons can show spinners without losing context.
  const factory AuthState.loading()                          = AuthLoading;

  /// User is signed in. Carries the domain entity.
  const factory AuthState.authenticated(UserEntity entity)   = Authenticated;

  /// No user signed in. The router sends here -> /login.
  const factory AuthState.unauthenticated()                  = UnAuthenticated;

  /// A transient failure to show (snackbar/inline). Not a persistent state —
  /// the BLoC returns to unauthenticated after surfacing it.
  const factory AuthState.error(String error)                = AuthError;
}