import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

// ── Auth
import 'package:kan_flow/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:kan_flow/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:kan_flow/features/auth/domain/repositories/auth_repository.dart';
import 'package:kan_flow/features/auth/domain/usecases/get_auth_state.dart';
import 'package:kan_flow/features/auth/domain/usecases/sign_in_with_email.dart';
import 'package:kan_flow/features/auth/domain/usecases/sign_in_with_google.dart';
import 'package:kan_flow/features/auth/domain/usecases/send_password_reset_email.dart';
import 'package:kan_flow/features/auth/domain/usecases/sign_out.dart';
import 'package:kan_flow/features/auth/domain/usecases/sign_up_with_email.dart';
import 'package:kan_flow/features/auth/domain/usecases/update_fcm_token.dart';
import '../../features/auth/domain/entities/user_entity.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/auth/presentation/bloc/auth_state.dart';

// ── Projects
import '../../features/projects/data/datasources/project_remote_data_source.dart';
import '../../features/projects/data/repositories/project_repository_impl.dart';
import '../../features/projects/domain/repositories/project_repository.dart';
import '../../features/projects/domain/usecases/add_member_usecase.dart';
import '../../features/projects/domain/usecases/create_project.dart';
import '../../features/projects/domain/usecases/delete_project.dart';
import '../../features/projects/domain/usecases/remove_member.dart';
import '../../features/projects/domain/usecases/update_project.dart';
import '../../features/projects/domain/usecases/watch_project.dart';
import '../../features/projects/domain/usecases/watch_projects.dart';
import '../../features/projects/presentation/bloc/projects_bloc.dart';

// ── Board
import '../../features/board/data/datasources/board_remote_data_source.dart';
import '../../features/board/data/repositories/boards_repository_impl.dart';
import '../../features/board/domain/repositories/board_repository.dart';
import '../../features/board/domain/usecases/assign_task.dart';
import '../../features/board/domain/usecases/create_column.dart';
import '../../features/board/domain/usecases/create_task.dart';
import '../../features/board/domain/usecases/delete_column.dart';
import '../../features/board/domain/usecases/delete_task.dart';
import '../../features/board/domain/usecases/move_task.dart';
import '../../features/board/domain/usecases/rename_column.dart';
import '../../features/board/domain/usecases/update_task.dart';
import '../../features/board/domain/usecases/watch_board.dart';
import '../../features/board/presentation/bloc/board_bloc.dart';

// ── Notifications
import '../../features/notifications/data/notifications_data.dart';
import '../../features/notifications/domain/notifications_domain.dart';
import '../../features/notifications/presentation/bloc/notifications_bloc.dart';

// ── Core
import '../network/network_info.dart';
import '../notifications/notification_service.dart';

final sl = GetIt.instance;

Future<void> setUpDependencies() async {
  _registerCore();
  _registerAuthFeature();
  _registerProjectsFeature();
  _registerBoardFeature();
  _registerNotificationsFeature();
}

// ════════════════════════════════════════════════════════════════
// CORE + EXTERNAL
// ════════════════════════════════════════════════════════════════

void _registerCore() {
  // internet connectivity checker
  sl.registerSingleton<InternetConnection>(InternetConnection());

  // check if the device is online
  sl.registerSingleton<NetworkInfo>(
    NetworkInfoImpl(connectionChecker: sl<InternetConnection>()),
  );

  // Firebase singletons (instances are already singletons internally)
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);

  // FCM + local notifications plugins
  sl.registerLazySingleton<FirebaseMessaging>(
        () => FirebaseMessaging.instance,
  );
  sl.registerLazySingleton<FlutterLocalNotificationsPlugin>(
        () => FlutterLocalNotificationsPlugin(),
  );

  // Notifications infrastructure — SINGLETON: one instance owns the local
  // notifications plugin, the Android channel, and the tap callback.
  // (This was the missing registration.)
  sl.registerLazySingleton<NotificationService>(() => NotificationService(
    firebaseMessaging: sl<FirebaseMessaging>(),
    localNotifications: sl<FlutterLocalNotificationsPlugin>(),
  ));
}

// ════════════════════════════════════════════════════════════════
// AUTH FEATURE
// ════════════════════════════════════════════════════════════════

void _registerAuthFeature() {
  // ── Data source
  sl.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImpl(
      auth: sl<FirebaseAuth>(),
      firestore: sl<FirebaseFirestore>(),
    ),
  );

  // ── Repository
  sl.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(
      authRemoteDataSource: sl<AuthRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  // ── Use cases
  sl.registerLazySingleton(
        () => SignInWithEmailUseCase(authRepository: sl<AuthRepository>()),
  );
  sl.registerLazySingleton(
        () => SignUpWithEmailUseCase(authRepository: sl<AuthRepository>()),
  );
  sl.registerLazySingleton(
        () => SignInWithGoogleUseCase(authRepository: sl<AuthRepository>()),
  );
  sl.registerLazySingleton(() => SignOut(sl<AuthRepository>()));
  sl.registerLazySingleton(() => GetAuthState(sl<AuthRepository>()));
  sl.registerLazySingleton(
        () => UpdateFcmTokenUseCase(authRepository: sl<AuthRepository>()),
  );
  sl.registerLazySingleton(
        () => SendPasswordResetEmailUseCase(authRepository: sl<AuthRepository>()),
  );

  // ── BLoC (factory: fresh instance on request)
  sl.registerFactory<AuthBloc>(
        () => AuthBloc(
      const AuthState.initial(),
      getAuthState: sl<GetAuthState>(),
      signInWithEmail: sl<SignInWithEmailUseCase>(),
      signUpWithEmail: sl<SignUpWithEmailUseCase>(),
      signInWithGoogle: sl<SignInWithGoogleUseCase>(),
      signOut: sl<SignOut>(),
    ),
  );
}

// ════════════════════════════════════════════════════════════════
// PROJECTS FEATURE
// ════════════════════════════════════════════════════════════════

void _registerProjectsFeature() {
  // ── Data source
  sl.registerLazySingleton<ProjectRemoteDataSource>(
        () => ProjectRemoteDataSourceImpl(firestore: sl<FirebaseFirestore>()),
  );

  // ── Repository
  sl.registerLazySingleton<ProjectRepository>(
        () => ProjectRepositoryImpl(
      projectRemoteDataSource: sl<ProjectRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  // ── Use cases
  sl.registerLazySingleton(
        () => WatchProjectsUseCase(repository: sl<ProjectRepository>()),
  );
  sl.registerLazySingleton(
        () => WatchProjectUseCase(repository: sl<ProjectRepository>()),
  );
  sl.registerLazySingleton(
        () => CreateProjectUseCase(repository: sl<ProjectRepository>()),
  );
  sl.registerLazySingleton(
        () => DeleteProjectUseCase(repository: sl<ProjectRepository>()),
  );
  sl.registerLazySingleton(
        () => AddMemberUseCase(repository: sl<ProjectRepository>()),
  );
  sl.registerLazySingleton(
        () => RemoveMemberUseCase(repository: sl<ProjectRepository>()),
  );
  sl.registerLazySingleton(
        () => UpdateProjectUseCase(repository: sl<ProjectRepository>()),
  );

  // ── BLoC (runtime param: current user)
  sl.registerFactoryParam<ProjectsBloc, UserEntity, void>(
        (user, _) => ProjectsBloc(
      watchProjects: sl<WatchProjectsUseCase>(),
      createProject: sl<CreateProjectUseCase>(),
      deleteProject: sl<DeleteProjectUseCase>(),
      updateProject: sl<UpdateProjectUseCase>(),
      currentUser: user,
    ),
  );
}

// ════════════════════════════════════════════════════════════════
// BOARD FEATURE
// ════════════════════════════════════════════════════════════════

void _registerBoardFeature() {
  // ── Data source
  sl.registerLazySingleton<BoardRemoteDataSource>(
        () => BoardRemoteDataSourceImpl(firestore: sl<FirebaseFirestore>()),
  );

  // ── Repository
  sl.registerLazySingleton<BoardRepository>(
        () => BoardRepositoryImpl(
      boardRemoteDataSource: sl<BoardRemoteDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  // ── Use cases (ALL of them — the BoardBloc resolves each one)
  sl.registerLazySingleton(
        () => WatchBoardUseCase(repository: sl<BoardRepository>()),
  );
  sl.registerLazySingleton(
        () => CreateTaskUseCase(repository: sl<BoardRepository>()),
  );
  sl.registerLazySingleton(
        () => MoveTaskUseCase(repository: sl<BoardRepository>()),
  );
  sl.registerLazySingleton(
        () => DeleteTaskUseCase(boardRepository: sl<BoardRepository>()),
  );
  sl.registerLazySingleton(
        () => AssignTaskUseCase(boardRepository: sl<BoardRepository>()),
  );
  sl.registerLazySingleton(
        () => UpdateTaskUseCase(repository: sl<BoardRepository>()),
  );
  sl.registerLazySingleton(
        () => CreateColumnUseCase(repository: sl<BoardRepository>()),
  );
  sl.registerLazySingleton(
        () => RenameColumnUseCase(repository: sl<BoardRepository>()),
  );
  sl.registerLazySingleton(
        () => DeleteColumnUseCase(repository: sl<BoardRepository>()),
  );

  // ── BLoC (TWO runtime params: projectId + current user)
  sl.registerFactoryParam<BoardBloc, String, UserEntity>(
        (projectId, user) => BoardBloc(
      watchBoard: sl<WatchBoardUseCase>(),
      watchProject: sl<WatchProjectUseCase>(),
      createTask: sl<CreateTaskUseCase>(),
      updateTask: sl<UpdateTaskUseCase>(),
      moveTask: sl<MoveTaskUseCase>(),
      deleteTask: sl<DeleteTaskUseCase>(),
      assignTask: sl<AssignTaskUseCase>(),
      addMember: sl<AddMemberUseCase>(),
      removeMember: sl<RemoveMemberUseCase>(),
      createColumn: sl<CreateColumnUseCase>(),
      renameColumn: sl<RenameColumnUseCase>(),
      deleteColumn: sl<DeleteColumnUseCase>(),
      createNotification: sl<CreateNotificationUseCase>(),
      projectId: projectId,
      currentUser: user,
    ),
  );
}

// ════════════════════════════════════════════════════════════════
// NOTIFICATIONS FEATURE
// ════════════════════════════════════════════════════════════════

void _registerNotificationsFeature() {
  // ── Data source
  sl.registerLazySingleton<NotificationRemoteDataSource>(
        () => NotificationRemoteDataSourceImpl(
      firestore: sl<FirebaseFirestore>(),
    ),
  );

  // ── Repository
  sl.registerLazySingleton<NotificationRepository>(
        () => NotificationRepositoryImpl(
      remoteDataSource: sl<NotificationRemoteDataSource>(),
    ),
  );

  // ── Use cases
  sl.registerLazySingleton(
        () => WatchNotificationsUseCase(repository: sl<NotificationRepository>()),
  );
  sl.registerLazySingleton(
        () => CreateNotificationUseCase(repository: sl<NotificationRepository>()),
  );
  sl.registerLazySingleton(
        () => MarkNotificationReadUseCase(repository: sl<NotificationRepository>()),
  );
  sl.registerLazySingleton(
        () => MarkAllNotificationsReadUseCase(repository: sl<NotificationRepository>()),
  );

  // ── BLoC (runtime param: userId)
  sl.registerFactoryParam<NotificationsBloc, String, void>(
        (userId, _) => NotificationsBloc(
      watchNotifications: sl<WatchNotificationsUseCase>(),
      markRead: sl<MarkNotificationReadUseCase>(),
      markAllRead: sl<MarkAllNotificationsReadUseCase>(),
      notificationService: sl<NotificationService>(),
      userId: userId,
    ),
  );
}