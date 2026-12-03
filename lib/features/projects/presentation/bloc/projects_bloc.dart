import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kan_flow/features/projects/presentation/bloc/projects_event.dart';
import 'package:kan_flow/features/projects/presentation/bloc/projects_state.dart';

import '../../../../core/error/failures.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../domain/entities/project_entity.dart';
import '../../domain/usecases/create_project.dart';
import '../../domain/usecases/delete_project.dart';
import '../../domain/usecases/update_project.dart';
import '../../domain/usecases/watch_projects.dart';

/// Drives the live projects list.
///
/// SAME PATTERN as AuthBloc's _authSubscription, applied to a collection:
///   started -> cancel-then-listen -> each emission fed back as an event
///   -> cancelled in close().
///
/// DESIGN: the bloc receives the current [UserEntity] at construction
/// (from the already-authenticated AuthBloc) instead of looking it up.
/// The router guarantees this page only exists when authenticated.
class ProjectsBloc extends Bloc<ProjectsEvent, ProjectsState> {
  final WatchProjectsUseCase _watchProjects;
  final CreateProjectUseCase _createProject;
  final DeleteProjectUseCase _deleteProject;
  final UpdateProjectUseCase _updateProject;
  final UserEntity currentUser;

  StreamSubscription<Either<Failure, List<ProjectEntity>>>? _subscription;

  ProjectsBloc({
    required this._watchProjects,
    required this._createProject,
    required this._deleteProject,
    required this._updateProject,
    required this.currentUser,
  }) : super(const ProjectsState.loading()) {
    on<ProjectStarted>(_onStarted);
    on<ProjectsUpdated>(_onProjectsUpdated);
    on<ProjectsCreateRequested>(_onCreateRequested);
    on<ProjectsDeleteRequested>(_onDeleteRequested);
    on<ProjectsUpdateRequested>(_onUpdateRequested);
    on<ProjectsActionErrorCleared>(_onActionErrorCleared);
  }

  // ──────────────────────────────────────────────────────────────
  // STREAM SUBSCRIPTION (the familiar pattern)
  // ──────────────────────────────────────────────────────────────

  void _onStarted(ProjectStarted event, Emitter<ProjectsState> emitter) {
    _subscription?.cancel();
    _subscription = _watchProjects(
      WatchProjectUseCaseParams(userId: event.userId),
    ).listen((result) => add(ProjectsEvent.projectsUpdated(result)));
  }

  void _onProjectsUpdated(
    ProjectsUpdated event,
    Emitter<ProjectsState> emitter,
  ) {
    event.result.fold((failure) => emitter(ProjectsState.error(failure.message)), (
      projects,
    ) {
      // Preserve in-flight action flags across snapshot updates.
      final prev = state;
      emitter(
        ProjectsState.loaded(
          projects: projects,
          actionInProgress: prev is ProjectsLoaded
              ? prev.actionInProgress
              : false,
          actionError: null,
        ),
      );
    });
  }

  // ──────────────────────────────────────────────────────────────
  // CREATE — note: NO manual list update on success.
  // The Firestore snapshot fires (latency compensation = instantly)
  // and _onProjectsUpdated rebuilds the list. Stream = source of truth,
  // exactly like auth.
  // ──────────────────────────────────────────────────────────────
  Future<void> _onCreateRequested(
    ProjectsCreateRequested event,
    Emitter<ProjectsState> emit,
  ) async {
    _setActionInProgress(emit, true);

    final result = await _createProject(
      CreateProjectUseCaseParams(
        name: event.name,
        description: event.description,
        colorHex: event.colorHex,
        ownerId: currentUser.id,
        ownerName: currentUser.name,
        ownerEmail: currentUser.email,
        ownerPhotoUrl: currentUser.photoUrl,
      ),
    );

    result.fold(
      (failure) => _setActionError(emit, failure.message),
      (_) => _setActionInProgress(emit, false),
    );
  }

  Future<void> _onDeleteRequested(
    ProjectsDeleteRequested event,
    Emitter<ProjectsState> emit,
  ) async {
    _setActionInProgress(emit, true);

    final result = await _deleteProject(
      DeleteProjectParams(
        project: event.project,
        requestedByUserId: currentUser.id,
      ),
    );

    result.fold(
      (failure) => _setActionError(emit, failure.message),
      (_) => _setActionInProgress(emit, false),
    );
  }

  Future<void> _onUpdateRequested(
    ProjectsUpdateRequested event,
    Emitter<ProjectsState> emit,
  ) async {
    _setActionInProgress(emit, true);

    final result = await _updateProject(
      UpdateProjectParams(
        project: event.project,
        name: event.name,
        description: event.description,
        colorHex: event.colorHex,
        requestedByUserId: currentUser.id,
      ),
    );

    result.fold(
      (failure) => _setActionError(emit, failure.message),
      (_) => _setActionInProgress(emit, false),
    );
  }

  void _onActionErrorCleared(
    ProjectsActionErrorCleared event,
    Emitter<ProjectsState> emit,
  ) {
    final s = state;
    if (s is ProjectsLoaded) {
      emit(
        ProjectsState.loaded(
          projects: s.projects,
          actionInProgress: s.actionInProgress,
          actionError: null,
        ),
      );
    }
  }

  // ──────────────────────────────────────────────────────────────
  // HELPERS
  // ──────────────────────────────────────────────────────────────
  void _setActionInProgress(Emitter<ProjectsState> emit, bool value) {
    final s = state;
    if (s is ProjectsLoaded) {
      emit(
        ProjectsState.loaded(
          projects: s.projects,
          actionInProgress: value,
          actionError: null,
        ),
      );
    }
  }

  void _setActionError(Emitter<ProjectsState> emit, String message) {
    final s = state;
    if (s is ProjectsLoaded) {
      emit(
        ProjectsState.loaded(
          projects: s.projects,
          actionInProgress: false,
          actionError: message,
        ),
      );
    } else {
      emit(ProjectsState.error(message));
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
