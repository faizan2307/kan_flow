import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:google_sign_in_platform_interface/google_sign_in_platform_interface.dart';
import 'package:google_sign_in_web/google_sign_in_web.dart' as gsi_web;
import 'package:kan_flow/features/auth/presentation/bloc/auth_state.dart';

import '../../domain/value_objects/auth_value_objects.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../widgets/auth_text_field.dart';

class LoginPage extends StatefulWidget {
  /// Called when the user wants to switch to the register screen.
  /// (Wire to go_router: context.go('/register').)
  final VoidCallback onNavigateToRegister;

  /// Called when the user taps "Forgot password?".
  final VoidCallback onNavigateToForgotPassword;

  const LoginPage({
    super.key,
    required this.onNavigateToRegister,
    required this.onNavigateToForgotPassword,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  /// Subscription to Google Sign-In authentication events (web only).
  /// On web, `authenticate()` is unsupported; we render `renderButton()` and
  /// listen to this stream for sign-in completions.
  StreamSubscription<GoogleSignInAuthenticationEvent>? _authEventSubscription;

  /// The web GoogleSignInPlugin instance registered during
  /// `GoogleSignIn.initialize()`. Used to call `renderButton()` so it shares the
  /// same underlying authentication-events controller that `GoogleSignIn.instance`
  /// forwards to its `authenticationEvents` stream.
  gsi_web.GoogleSignInPlugin? _gsiPlugin;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      _gsiPlugin = GoogleSignInPlatform.instance is gsi_web.GoogleSignInPlugin
          ? GoogleSignInPlatform.instance as gsi_web.GoogleSignInPlugin
          : null;
      _authEventSubscription =
          GoogleSignIn.instance.authenticationEvents.listen(
        _onGoogleAuthEvent,
        onError: _onGoogleAuthError,
      );
    }
  }

  @override
  void dispose() {
    _authEventSubscription?.cancel();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    // Hide keyboard.
    FocusScope.of(context).unfocus();
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
        AuthEvent.signInRequested(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        ),
      );
    }
  }

  void _signInWithGoogle() {
    if (kIsWeb) {
      // On web the renderButton widget handles the interactive flow — the
      // result arrives via the authenticationEvents stream subscribed in
      // initState(). Nothing to do here except keep the button responsive.
      return;
    }
    context.read<AuthBloc>().add(const AuthEvent.googleSignInRequested());
  }

  /// Handles Google Sign-In completion events (web only). The web flow uses
  /// `renderButton()` rather than `authenticate()`, so the user taps the GSI
  /// button and the JS SDK pushes an `AuthenticationEventSignIn` here.
  void _onGoogleAuthEvent(GoogleSignInAuthenticationEvent event) async {
    if (event case GoogleSignInAuthenticationEventSignIn(:final user)) {
      final idToken = user.authentication.idToken;
      if (idToken == null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Google did not return an ID token.'),
              backgroundColor: Colors.red,
            ),
          );
        }
        return;
      }

      try {
        final credential =
            GoogleAuthProvider.credential(idToken: idToken);
        await FirebaseAuth.instance.signInWithCredential(credential);
        // The auth stream (authStateChanges) drives Authenticated via the BLoC,
        // so we don't emit anything here — the stream does it for us.
      } on FirebaseAuthException catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                e.message ?? 'Google sign-in failed',
              ),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Google sign-in failed. Please try again.'),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
        }
      }
    }
  }

  void _onGoogleAuthError(Object error) {
    // Errors surface via Firebase errors in signInWithCredential, but if the
    // JS SDK itself errors (e.g. configuration), report it.
    debugPrint('Google Sign-In web error: $error');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<AuthBloc, AuthState>(
          builder: (context, state) {
            final isLoading = state is AuthLoading;
            return Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // ── Brand mark ──
                        _BrandHeader(theme: theme),
                        const SizedBox(height: 40),

                        Text(
                          'Welcome back',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Sign in to pick up where your team left off.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 28),

                        // ── Email ──
                        AuthTextField(
                          controller: _emailController,
                          label: 'Email',
                          icon: Icons.mail_outline,
                          keyboardType: TextInputType.emailAddress,
                          validator: Email.validate,
                        ),
                        const SizedBox(height: 16),

                        // ── Password ──
                        AuthPasswordField(
                          controller: _passwordController,
                          validator: (v) => (v == null || v.isEmpty)
                              ? 'Password is required'
                              : null,
                          onFieldSubmitted: (_) => _submit(),
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: isLoading
                                ? null
                                : widget.onNavigateToForgotPassword,
                            child: const Text('Forgot password?'),
                          ),
                        ),
                        const SizedBox(height: 8),

                        // ── Sign in ──
                        FilledButton(
                          onPressed: isLoading ? null : _submit,
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Text('Sign in'),
                        ),
                        const SizedBox(height: 16),

                        _OrDivider(theme: theme),
                        const SizedBox(height: 16),

                        // ── Google ──
                        if (kIsWeb)
                          // Web: use google_sign_in_web's renderButton widget.
                          // We grab the plugin instance registered during
                          // GoogleSignIn.initialize() (via
                          // GoogleSignInPlatform.instance) so the renderButton
                          // and the authenticationEvents stream we subscribed to
                          // in initState share one controller. renderButton()
                          // handles its own "loading" state internally.
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: _gsiPlugin != null
                                ? _gsiPlugin!.renderButton(
                                    configuration: gsi_web.GSIButtonConfiguration(
                                      type: gsi_web.GSIButtonType.standard,
                                      theme: gsi_web.GSIButtonTheme.outline,
                                      size: gsi_web.GSIButtonSize.large,
                                      text: gsi_web.GSIButtonText.continueWith,
                                      shape: gsi_web.GSIButtonShape.rectangular,
                                    ),
                                  )
                                : const SizedBox(
                                    width: double.infinity,
                                    height: 48,
                                    child: Center(
                                      child: Text('Loading…'),
                                    ),
                                  ),
                          )
                        else
                          OutlinedButton.icon(
                            onPressed: isLoading ? null : _signInWithGoogle,
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            icon: const Icon(Icons.g_mobiledata, size: 28),
                            label: const Text('Continue with Google'),
                          ),
                        const SizedBox(height: 24),

                        // ── Switch to register ──
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "New to KanFlow? ",
                              style: theme.textTheme.bodyMedium,
                            ),
                            GestureDetector(
                              onTap: isLoading
                                  ? null
                                  : widget.onNavigateToRegister,
                              child: Text(
                                'Create an account',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
          listener: (context, state) {
            if (state is AuthError) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(state.error),
                    backgroundColor: theme.colorScheme.error,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
            }
          },
        ),
      ),
    );
  }
}

class _BrandHeader extends StatelessWidget {
  final ThemeData theme;

  const _BrandHeader({required this.theme});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.view_kanban_outlined, color: Colors.white),
        ),
        const SizedBox(width: 12),
        Text(
          'KanFlow',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
        ),
      ],
    );
  }
}

class _OrDivider extends StatelessWidget {
  final ThemeData theme;

  const _OrDivider({required this.theme});

  @override
  Widget build(BuildContext context) {
    final color = theme.colorScheme.outline.withValues(alpha: 0.4);
    return Row(
      children: [
        Expanded(child: Divider(color: color)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'or',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        Expanded(child: Divider(color: color)),
      ],
    );
  }
}
