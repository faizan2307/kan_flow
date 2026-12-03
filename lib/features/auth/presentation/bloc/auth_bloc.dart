import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kan_flow/core/usecase/usecase.dart';
import 'package:kan_flow/features/auth/domain/usecases/get_auth_state.dart';
import 'package:kan_flow/features/auth/domain/usecases/sign_in_with_email.dart';
import 'package:kan_flow/features/auth/domain/usecases/sign_in_with_google.dart';
import 'package:kan_flow/features/auth/domain/usecases/sign_out.dart';
import 'package:kan_flow/features/auth/domain/usecases/sign_up_with_email.dart';
import 'package:kan_flow/features/auth/presentation/bloc/auth_event.dart';
import 'package:kan_flow/features/auth/presentation/bloc/auth_state.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/value_objects/auth_value_objects.dart';

/// Orchestrates auth for the whole app.
///
/// KEY PATTERN: the BLoC subscribes to GetAuthState (the stream) and feeds each
/// emission back in as an AuthStateChanged event. This means:
///  - The auth stream is the single source of truth for "who is logged in".
///  - User actions (sign in/up/out) just TRIGGER Firebase; they don't directly
///    set Authenticated. The resulting stream emission does.
///  - Everything flows through one event queue -> deterministic, testable.

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final GetAuthState _getAuthState;
  final SignInWithEmailUseCase _signInWithEmail;
  final SignUpWithEmailUseCase _signUpWithEmail;
  final SignInWithGoogleUseCase _signInWithGoogle;
  final SignOut _signOut;

  StreamSubscription<Either<Failure, UserEntity?>>? _authSubscription;

  AuthBloc(
    super.initialState, {
    required this._getAuthState,
    required this._signInWithEmail,
    required this._signUpWithEmail,
    required this._signInWithGoogle,
    required this._signOut,
  }) {
    on<AuthStarted>(_onStarted);
    on<AuthStateChanged>(_onAuthStateChanged);
    on<LoginEvent>(_onSignInRequested);
    on<AuthSignUpRequested>(_onSignUpRequested);
    on<AuthGoogleSignInRequested>(_onGoogleSignInRequested);
    on<AuthSignOutRequested>(_onSignOutRequested);
  }

  // ──────────────────────────────────────────────────────────────
  // STREAM SUBSCRIPTION
  // ──────────────────────────────────────────────────────────────

  void _onStarted(AuthStarted event, Emitter<AuthState> emitter) {
    // Subscribe once. Each emission becomes an AuthStateChanged event.
    _authSubscription?.cancel();
    _authSubscription = _getAuthState(const NoParams()).listen((either) {
      either.fold(
        (failure) => add(const AuthEvent.authStateChanged(null)),
        (user) => add(AuthEvent.authStateChanged(user)),
      );
    });
  }

  void _onAuthStateChanged(AuthStateChanged event, Emitter<AuthState> emitter) {
    if (event.user != null) {
      emitter(AuthState.authenticated(event.user!));
    } else {
      emitter(const AuthState.unauthenticated());
    }
  }

  Future<void> _onSignInRequested(
    LoginEvent event,
    Emitter<AuthState> emitter,
  ) async {
    emitter(AuthState.loading());

    final Email email;
    final Password password;
    try {
      email = Email(event.email);
      password = Password(event.password);
    } on ArgumentError catch (e) {
      emitter(AuthState.error(e.message.toString()));
      return;
    }
    final result = await _signInWithEmail(
      SignInWithEmailParams(email: email, password: password),
    );
    // On success we DON'T emit Authenticated here — the auth stream will,
    // keeping a single source of truth. We only surface failures.

    result.fold((failure) => emitter(AuthState.error(failure.message)), (_) {
      /* stream drives the authenticated state */
    });
  }

  // ──────────────────────────────────────────────────────────────
  // EMAIL SIGN UP
  // ──────────────────────────────────────────────────────────────
  Future<void> _onSignUpRequested(
    AuthSignUpRequested signUpEvent,
    Emitter<AuthState> emitter,
  ) async {
    emitter(const AuthState.loading());
    final Email email;
    final Password password;
    try {
      email = Email(signUpEvent.email);
      password = Password(signUpEvent.password);
    } on ArgumentError catch (e) {
      emitter(AuthState.error(e.message.toString()));
      return;
    }
    final result = await _signUpWithEmail(
      SignUpWithEmailParams(
        email: email,
        password: password,
        name: signUpEvent.name.trim(),
      ),
    );
    result.fold((failure) => emitter(AuthState.error(failure.message)), (_) {
      /* stream drives the authenticated state */
    });
  }

  // ──────────────────────────────────────────────────────────────
  // GOOGLE SIGN IN
  // ──────────────────────────────────────────────────────────────
  Future<void> _onGoogleSignInRequested(
    AuthGoogleSignInRequested event,
    Emitter<AuthState> emitter,
  ) async {
    emitter(const AuthState.loading());
    final result = await _signInWithGoogle(const NoParams());
    result.fold((failure) => emitter(AuthState.error(failure.message)), (_) {
      /* stream drives the authenticated state */
    });
  }

  Future<void> _onSignOutRequested(
    AuthSignOutRequested signOutEvent,
    Emitter<AuthState> emitter,
  ) async {
    emitter(const AuthState.loading());
    final model = await _signOut(const NoParams());
    model.fold((failure) => emitter(AuthState.error(failure.message)), (_) {
      /* stream emits null -> Unauthenticated */
    });
  }

  @override
  Future<void> close() {
    _authSubscription?.cancel();
    return super.close();
  }
}
