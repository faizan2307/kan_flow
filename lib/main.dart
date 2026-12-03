import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

import 'app/router/app_router.dart';
import 'app/theme/app_theme.dart';
import 'core/di/injection_container.dart';
import 'core/network/connectivity_banner.dart';
import 'core/notifications/fcm_token_registrar.dart';
import 'core/notifications/notification_service.dart';
import 'core/theme/theme_cubit.dart';
import 'features/auth/domain/usecases/update_fcm_token.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/bloc/auth_event.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Background handler MUST be registered before runApp, and the function
  // must be top-level (it is — lives in notification_service.dart).
  // On web, background FCM requires a service worker; skip handler registration here.
  if (!kIsWeb) {
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  }

  // On web, serverClientId is not supported; the client ID is read from the
  // <meta name="google-signin-client_id"> tag in web/index.html instead.
  await GoogleSignIn.instance.initialize(
    serverClientId:
        kIsWeb ? null : "102353825177-ubknebb030thptkrm1s22qth1fik05ol.apps.googleusercontent.com",
  );

  // Local on-device settings (currently: theme mode). No server round trip.
  await Hive.initFlutter();
  final themeCubit = await ThemeCubit.create();

  await setUpDependencies();
  sl.registerSingleton<ThemeCubit>(themeCubit);

  // Initialize the notification plumbing (permission prompt appears here).
  // Skipped on web — FCM service worker and local notifications aren't
  // supported in this deployment; the Firestore-based notifications feed
  // still works in-app.
  if (!kIsWeb) {
    await sl<NotificationService>().initialize();
  }

  runApp(KanFlowApp(themeCubit: themeCubit));
}

class KanFlowApp extends StatefulWidget {
  final ThemeCubit themeCubit;

  const KanFlowApp({super.key, required this.themeCubit});

  @override
  State<KanFlowApp> createState() => _KanFlowAppState();
}

class _KanFlowAppState extends State<KanFlowApp> {
  late final AuthBloc _authBloc;
  late final GoRouter _router;
  late final FcmTokenRegistrar _fcmTokenRegistrar;

  @override
  void initState() {
    super.initState();

    // Created once here (not inside build/BlocProvider.create) so the
    // GoRouter instance below is stable and the notification tap handler
    // can hold a reference to it.
    _authBloc = sl<AuthBloc>()..add(const AuthEvent.authStarted());

    _fcmTokenRegistrar = FcmTokenRegistrar(
      authBloc: _authBloc,
      notificationService: sl<NotificationService>(),
      updateFcmTokenUseCase: sl<UpdateFcmTokenUseCase>(),
    )..start();

    _router = buildRouter(_authBloc);

    // Deep-link a tapped notification (foreground banner, background tray,
    // or terminated cold-start) straight to its board.
    sl<NotificationService>().onNotificationTap = (data) {
      final projectId = data['projectId'] as String?;
      if (projectId == null || projectId.isEmpty) return;
      _router.push('/board/$projectId', extra: data['projectName'] as String?);
    };
  }

  @override
  void dispose() {
    _fcmTokenRegistrar.dispose();
    _authBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AuthBloc>.value(
      value: _authBloc,
      child: BlocProvider<ThemeCubit>.value(
        value: widget.themeCubit,
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) {
            return MaterialApp.router(
              title: 'KanFlow',
              debugShowCheckedModeBanner: false,
              themeMode: themeMode,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              routerConfig: _router,
              builder: (context, child) => ConnectivityBanner(
                connection: sl<InternetConnection>(),
                child: child ?? const SizedBox.shrink(),
              ),
            );
          },
        ),
      ),
    );
  }
}
