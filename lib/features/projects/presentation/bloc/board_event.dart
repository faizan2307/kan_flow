import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../board/domain/entities/board_entity.dart';
import '../../../board/domain/entities/task_entity.dart';
import '../../domain/entities/project_entity.dart';

part 'board_event.freezed.dart';

@freezed
sealed class BoardEvent with _$BoardEvent {
  const factory BoardEvent.started() = BoardStarted;

  const factory BoardEvent.boardUpdated(
      Either<Failure, BoardEntity> result,
      ) = BoardUpdated;

  /// INTERNAL: watchProject stream emission fed back as an event.
  const factory BoardEvent.projectUpdated(
      Either<Failure, ProjectEntity> result,
      ) = BoardProjectUpdated;

  const factory BoardEvent.taskDropped({
    required String taskId,
    required String toColumnId,
    required int dropPosition,
  }) = BoardTaskDropped;

  const factory BoardEvent.createTaskRequested({
    required String columnId,
    required String title,
    String? description,
    @Default(TaskPriority.medium) TaskPriority priority,
    DateTime? dueDate,
  }) = BoardCreateTaskRequested;

  const factory BoardEvent.deleteTaskRequested({
    required String taskId,
  }) = BoardDeleteTaskRequested;

  // ── NEW: assignment ──

  /// member == null -> unassign.
  const factory BoardEvent.assignTaskRequested({
    required String taskId,
    ProjectMemberEntity? member,
  }) = BoardAssignTaskRequested;

  // ── NEW: member management (board screen owns the members sheet) ──

  const factory BoardEvent.addMemberRequested({
    required String email,
    @Default(ProjectRole.member) ProjectRole role,
  }) = BoardAddMemberRequested;

  const factory BoardEvent.removeMemberRequested({
    required ProjectMemberEntity member,
  }) = BoardRemoveMemberRequested;

  const factory BoardEvent.actionErrorCleared() = BoardActionErrorCleared;
}