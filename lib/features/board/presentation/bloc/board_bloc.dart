import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../../notifications/domain/notifications_domain.dart';
import '../../../projects/domain/entities/project_entity.dart';

import '../../../projects/domain/usecases/add_member_usecase.dart';
import '../../domain/usecases/assign_task.dart';
import '../../../projects/domain/usecases/remove_member.dart';
import '../../../projects/domain/usecases/watch_project.dart';
import 'board_event.dart';
import '../../domain/entities/board_entity.dart';
import '../../domain/usecases/create_column.dart';
import '../../domain/usecases/create_task.dart';
import '../../domain/usecases/delete_column.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/move_task.dart';
import '../../domain/usecases/rename_column.dart';
import '../../domain/usecases/update_task.dart';
import '../../domain/usecases/watch_board.dart';
import 'board_state.dart';

/// UPDATED for Phase 6C: TWO subscriptions, one state.
///
///   watchBoard   ──┐
///                  ├──> latest-of-each cached -> BoardLoaded(board, project)
///   watchProject ──┘
///
/// BoardLoaded requires BOTH, so the bloc caches the latest of each and
/// emits only once both have arrived (a hand-rolled combineLatest at the
/// bloc level — same idea as the RxDart merge in the data layer, one level
/// up). After that, either stream re-emitting refreshes the shared state.
class BoardBloc extends Bloc<BoardEvent, BoardState> {
  final WatchBoardUseCase _watchBoard;
  final WatchProjectUseCase _watchProject;
  final CreateTaskUseCase _createTask;
  final UpdateTaskUseCase _updateTask;
  final MoveTaskUseCase _moveTask;
  final DeleteTaskUseCase _deleteTask;
  final AssignTaskUseCase _assignTask;
  final AddMemberUseCase _addMember;
  final RemoveMemberUseCase _removeMember;
  final CreateColumnUseCase _createColumn;
  final RenameColumnUseCase _renameColumn;
  final DeleteColumnUseCase _deleteColumn;
  final String projectId;
  final UserEntity currentUser;
  final CreateNotificationUseCase _createNotification;

  StreamSubscription<Either<Failure, BoardEntity>>? _boardSubscription;
  StreamSubscription<Either<Failure, ProjectEntity>>? _projectSubscription;

  // Latest-of-each caches for the combine.
  BoardEntity? _latestBoard;
  ProjectEntity? _latestProject;

  BoardBloc({
    required this._watchBoard,
    required this._watchProject,
    required this._createTask,
    required this._updateTask,
    required this._moveTask,
    required this._deleteTask,
    required this._assignTask,
    required this._addMember,
    required this._removeMember,
    required this._createColumn,
    required this._renameColumn,
    required this._deleteColumn,
    required this.projectId,
    required this.currentUser,
    required this._createNotification,
  }) : super(const BoardState.loading()) {
    on<BoardStarted>(_onStarted);
    on<BoardUpdated>(_onBoardUpdated);
    on<BoardProjectUpdated>(_onProjectUpdated);
    on<BoardTaskDropped>(_onTaskDropped);
    on<BoardCreateTaskRequested>(_onCreateTaskRequested);
    on<BoardUpdateTaskRequested>(_onUpdateTaskRequested);
    on<BoardDeleteTaskRequested>(_onDeleteTaskRequested);
    on<BoardAssignTaskRequested>(_onAssignTaskRequested);
    on<BoardAddMemberRequested>(_onAddMemberRequested);
    on<BoardRemoveMemberRequested>(_onRemoveMemberRequested);
    on<BoardCreateColumnRequested>(_onCreateColumnRequested);
    on<BoardRenameColumnRequested>(_onRenameColumnRequested);
    on<BoardDeleteColumnRequested>(_onDeleteColumnRequested);
    on<BoardActionErrorCleared>(_onActionErrorCleared);
  }

  // ──────────────────────────────────────────────────────────────
  // SUBSCRIPTIONS
  // ──────────────────────────────────────────────────────────────

  void _onStarted(BoardStarted event, Emitter<BoardState> emit) {
    _boardSubscription?.cancel();
    _boardSubscription = _watchBoard(
      WatchBoardParams(projectId: projectId),
    ).listen((result) => add(BoardEvent.boardUpdated(result)));

    _projectSubscription?.cancel();
    _projectSubscription = _watchProject(
      WatchProjectParams(projectId: projectId),
    ).listen((result) => add(BoardEvent.projectUpdated(result)));
  }

  void _onBoardUpdated(BoardUpdated event, Emitter<BoardState> emit) {
    event.result.fold((failure) => emit(BoardState.error(failure.message)), (
      board,
    ) {
      _latestBoard = board;
      _emitIfReady(emit);
    });
  }

  void _onProjectUpdated(BoardProjectUpdated event, Emitter<BoardState> emit) {
    event.result.fold((failure) => emit(BoardState.error(failure.message)), (
      project,
    ) {
      _latestProject = project;
      _emitIfReady(emit);
    });
  }

  /// Emit loaded only when BOTH caches are filled; preserve action flags.
  void _emitIfReady(Emitter<BoardState> emit) {
    final board = _latestBoard;
    final project = _latestProject;
    if (board == null || project == null) return;

    final prev = state;
    emit(
      BoardState.loaded(
        board: board,
        project: project,
        actionInProgress: prev is BoardLoaded ? prev.actionInProgress : false,
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────
  // DRAG & DROP / TASK CRUD (unchanged from Phase 4C)
  // ──────────────────────────────────────────────────────────────

  Future<void> _onTaskDropped(
    BoardTaskDropped event,
    Emitter<BoardState> emit,
  ) async {
    final s = state;
    if (s is! BoardLoaded) return;

    final result = await _moveTask(
      MoveTaskParams(
        board: s.board,
        taskId: event.taskId,
        toColumnId: event.toColumnId,
        dropPosition: event.dropPosition,
      ),
    );
    result.fold((f) => _setActionError(emit, f.message), (_) {});
  }

  Future<void> _onCreateTaskRequested(
    BoardCreateTaskRequested event,
    Emitter<BoardState> emit,
  ) async {
    final s = state;
    if (s is! BoardLoaded) return;

    _setActionInProgress(emit, true);

    final result = await _createTask(
      CreateTaskParams(
        board: s.board,
        columnId: event.columnId,
        title: event.title,
        description: event.description,
        priority: event.priority,
        dueDate: event.dueDate,
        createdById: currentUser.id,
      ),
    );
    result.fold(
      (f) => _setActionError(emit, f.message),
      (_) => _setActionInProgress(emit, false),
    );
  }

  Future<void> _onUpdateTaskRequested(
    BoardUpdateTaskRequested event,
    Emitter<BoardState> emit,
  ) async {
    final s = state;
    if (s is! BoardLoaded) return;

    _setActionInProgress(emit, true);

    final result = await _updateTask(
      UpdateTaskParams(
        board: s.board,
        taskId: event.taskId,
        title: event.title,
        description: event.description,
        priority: event.priority,
        dueDate: event.dueDate,
      ),
    );
    result.fold(
      (f) => _setActionError(emit, f.message),
      (_) => _setActionInProgress(emit, false),
    );
  }

  Future<void> _onDeleteTaskRequested(
    BoardDeleteTaskRequested event,
    Emitter<BoardState> emit,
  ) async {
    final result = await _deleteTask(
      DeleteTaskParams(projectId: projectId, taskId: event.taskId),
    );
    result.fold((f) => _setActionError(emit, f.message), (_) {});
  }

  // ──────────────────────────────────────────────────────────────
  // NEW: ASSIGNMENT
  // ──────────────────────────────────────────────────────────────

  Future<void> _onAssignTaskRequested(
    BoardAssignTaskRequested event,
    Emitter<BoardState> emit,
  ) async {
    final s = state;
    if (s is! BoardLoaded) return;

    final result = await _assignTask(
      AssignTaskParams(
        board: s.board,
        taskId: event.taskId,
        projectMembers: s.project.members,
        member: event.member,
      ),
    );
    // Success: the tasks stream re-emits with the new assignee. No emit.
    // result.fold((f) => _setActionError(emit, f.message), (_) {});
    await result.fold((f) async => _setActionError(emit, f.message), (
      task,
    ) async {
      final assignee = event.member;
      // Notify only on ASSIGN (not unassign) and not self-assignment.
      if (assignee != null && assignee.userId != currentUser.id) {
        // Fire-and-forget: a failed notification must not fail the assign.
        await _createNotification(
          CreateNotificationParams(
            recipientUserId: assignee.userId,
            type: NotificationType.taskAssigned,
            title: 'New task assigned',
            body:
                '${currentUser.name} assigned you "${task.title}" in ${s.project.name}',
            projectId: s.project.id,
            projectName: s.project.name,
            taskId: task.id,
          ),
        );
      }
    });
  }

  // ──────────────────────────────────────────────────────────────
  // NEW: MEMBER MANAGEMENT
  // ──────────────────────────────────────────────────────────────

  Future<void> _onAddMemberRequested(
    BoardAddMemberRequested event,
    Emitter<BoardState> emit,
  ) async {
    final s = state;
    if (s is! BoardLoaded) return;

    _setActionInProgress(emit, true);

    final result = await _addMember(
      AddMembersParams(
        project: s.project,
        email: event.email,
        role: event.role,
        requestedByUserId: currentUser.id,
      ),
    );
    // Success: watchProject re-emits the project with the new member —
    // the sheet updates through the stream. Only stop the spinner.
    result.fold(
      (f) => _setActionError(emit, f.message),
      (_) => _setActionInProgress(emit, false),
    );
  }

  Future<void> _onRemoveMemberRequested(
    BoardRemoveMemberRequested event,
    Emitter<BoardState> emit,
  ) async {
    final s = state;
    if (s is! BoardLoaded) return;

    final result = await _removeMember(
      RemoveMemberParams(
        project: s.project,
        member: event.member,
        requestedByUserId: currentUser.id,
      ),
    );
    result.fold((f) => _setActionError(emit, f.message), (_) {});
  }

  // ──────────────────────────────────────────────────────────────
  // COLUMN MANAGEMENT
  // ──────────────────────────────────────────────────────────────

  Future<void> _onCreateColumnRequested(
    BoardCreateColumnRequested event,
    Emitter<BoardState> emit,
  ) async {
    final s = state;
    if (s is! BoardLoaded) return;

    _setActionInProgress(emit, true);
    final result = await _createColumn(
      CreateColumnParams(
        board: s.board,
        name: event.name,
        colorHex: event.colorHex,
      ),
    );
    result.fold(
      (f) => _setActionError(emit, f.message),
      (_) => _setActionInProgress(emit, false),
    );
  }

  Future<void> _onRenameColumnRequested(
    BoardRenameColumnRequested event,
    Emitter<BoardState> emit,
  ) async {
    final s = state;
    if (s is! BoardLoaded) return;

    final result = await _renameColumn(
      RenameColumnParams(
        board: s.board,
        columnId: event.columnId,
        name: event.name,
      ),
    );
    result.fold((f) => _setActionError(emit, f.message), (_) {});
  }

  Future<void> _onDeleteColumnRequested(
    BoardDeleteColumnRequested event,
    Emitter<BoardState> emit,
  ) async {
    final s = state;
    if (s is! BoardLoaded) return;

    final result = await _deleteColumn(
      DeleteColumnParams(board: s.board, columnId: event.columnId),
    );
    result.fold((f) => _setActionError(emit, f.message), (_) {});
  }

  // ──────────────────────────────────────────────────────────────
  // HELPERS + CLEANUP
  // ──────────────────────────────────────────────────────────────

  void _onActionErrorCleared(
    BoardActionErrorCleared event,
    Emitter<BoardState> emit,
  ) {
    final s = state;
    if (s is BoardLoaded) {
      emit(
        BoardState.loaded(
          board: s.board,
          project: s.project,
          actionInProgress: s.actionInProgress,
        ),
      );
    }
  }

  void _setActionInProgress(Emitter<BoardState> emit, bool value) {
    final s = state;
    if (s is BoardLoaded) {
      emit(
        BoardState.loaded(
          board: s.board,
          project: s.project,
          actionInProgress: value,
        ),
      );
    }
  }

  void _setActionError(Emitter<BoardState> emit, String message) {
    final s = state;
    if (s is BoardLoaded) {
      emit(
        BoardState.loaded(
          board: s.board,
          project: s.project,
          actionInProgress: false,
          actionError: message,
        ),
      );
    } else {
      emit(BoardState.error(message));
    }
  }

  @override
  Future<void> close() {
    _boardSubscription?.cancel();
    _projectSubscription?.cancel(); // BOTH — every listen has its cancel
    return super.close();
  }
}
