import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'app/router/app_router.dart';
import 'core/di/injection_container.dart';
import 'core/notifications/fcm_token_registrar.dart';
import 'core/notifications/notification_service.dart';
import 'features/auth/domain/usecases/update_fcm_token.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/bloc/auth_event.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Background handler MUST be registered before runApp, and the function
  // must be top-level (it is — lives in notification_service.dart).
  // FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  await GoogleSignIn.instance.initialize(
    serverClientId:
        "102353825177-ubknebb030thptkrm1s22qth1fik05ol.apps.googleusercontent.com",
  );

  await setUpDependencies();
  // Initialize the notification plumbing (permission prompt appears here).
  await sl<NotificationService>().initialize();

  runApp(const KanFlowApp());
}

class KanFlowApp extends StatelessWidget {
  const KanFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // Create the AuthBloc once at the root and immediately start listening
      // to the auth-state stream via AuthStarted.
      create: (_) {
        final authBloc = sl<AuthBloc>()..add(const AuthEvent.authStarted());
        FcmTokenRegistrar(
          authBloc: authBloc,
          notificationService: sl<NotificationService>(),
          updateFcmTokenUseCase: sl<UpdateFcmTokenUseCase>(),
        ).start();
        return authBloc;
      },
      child: Builder(
        builder: (context) {
          final authBloc = context.read<AuthBloc>();
          final router = buildRouter(authBloc);

          return MaterialApp.router(
            title: 'KanFlow',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorSchemeSeed: const Color(0xFF6366F1),
              useMaterial3: true,
            ),
            darkTheme: ThemeData(
              colorSchemeSeed: const Color(0xFF6366F1),
              brightness: Brightness.dark,
              useMaterial3: true,
            ),
            routerConfig: router,
          );
        },
      ),
    );
  }
}
