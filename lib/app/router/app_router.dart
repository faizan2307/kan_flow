import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kan_flow/features/auth/presentation/bloc/auth_bloc.dart';

import '../../core/di/injection_container.dart';
import '../../features/auth/domain/entities/user_entity.dart';
import '../../features/auth/presentation/bloc/auth_state.dart';
import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/auth/presentation/pages/splash.dart';
import '../../features/board/presentation/bloc/board_bloc.dart';
import '../../features/board/presentation/bloc/board_event.dart';
import '../../features/board/presentation/pages/board_page.dart';
import '../../features/notifications/presentation/bloc/notifications_bloc.dart';
import '../../features/projects/presentation/bloc/projects_bloc.dart';
import '../../features/projects/presentation/bloc/projects_event.dart';
import '../../features/projects/presentation/pages/projects_page.dart';

/// Wraps a [Stream] so go_router re-evaluates `redirect` whenever the stream
/// (here: the AuthBloc state stream) emits. This is the bridge between BLoC
/// state and navigation.
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

/// Build the app router. Pass in the AuthBloc so redirect can read auth state.
GoRouter buildRouter(AuthBloc authBloc) {
  return GoRouter(
    initialLocation: '/splash',
    // Re-run redirect whenever auth state changes.
    refreshListenable: GoRouterRefreshStream(authBloc.stream),
    redirect: (context, state) {
      final authState = authBloc.state;

      final onSplash = state.matchedLocation == '/splash';
      final loggingIn = state.matchedLocation == '/login';
      final registering = state.matchedLocation == '/register';
      final resettingPassword = state.matchedLocation == '/forgot-password';
      final onAuthScreen = loggingIn || registering || resettingPassword;
      if (authState is AuthInitial) {
        return onSplash ? null : '/splash';
      }

      // A user-triggered request is in flight (sign-in/sign-up/sign-out).
      // Stay put — the CURRENT screen shows its own progress indicator.
      if (authState is AuthLoading) {
        return null;
      }

      final isAuthenticated = authState is Authenticated;

      if (isAuthenticated) {
        if (onSplash || onAuthScreen) return '/home';
        return null;
      }

      if (onSplash || !onAuthScreen) return '/login';
      return null;
    },

    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => LoginPage(
          onNavigateToRegister: () => context.push('/register'),
          onNavigateToForgotPassword: () => context.push('/forgot-password'),
        ),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) =>
            RegisterPage(onNavigateToLogin: () => context.go('/login')),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) =>
            ForgotPasswordPage(onDone: () => context.pop()),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) {
          final user = _authenticatedUser(context);
          // Momentary race between an auth transition and the redirect
          // above re-running — show the splash rather than crash.
          if (user == null) return const SplashPage();

          return MultiBlocProvider(
            providers: [
              BlocProvider(
                lazy: false,
                create: (_) =>
                    sl<NotificationsBloc>(param1: user.id)
                      ..add(const NotificationsEvent.started()),
              ),
              BlocProvider(
                create: (_) =>
                    sl<ProjectsBloc>(param1: user)
                      ..add(ProjectsEvent.started(userId: user.id)),
              ),
            ],
            child: const ProjectsPage(),
          );
        },
      ),
      GoRoute(
        path: '/board/:projectId',
        builder: (context, state) {
          final projectId = state.pathParameters['projectId']!;
          // Project name passed as extra to avoid a re-fetch just for the title.
          final projectName = (state.extra as String?) ?? 'Board';

          final user = _authenticatedUser(context);
          if (user == null) return const SplashPage();

          return BlocProvider(
            create: (_) =>
                sl<BoardBloc>(param1: projectId, param2: user)
                  ..add(const BoardEvent.started()),
            child: BoardPage(projectName: projectName),
          );
        },
      ),
    ],
  );
}

/// The currently signed-in user, or null if the auth state isn't
/// [Authenticated] right now (see the redirect races noted above).
UserEntity? _authenticatedUser(BuildContext context) {
  final state = context.read<AuthBloc>().state;
  return state is Authenticated ? state.entity : null;
}
