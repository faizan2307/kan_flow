import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../projects/domain/entities/project_entity.dart';
import '../../domain/entities/board_entity.dart';
import '../../domain/entities/task_entity.dart';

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

  const factory BoardEvent.updateTaskRequested({
    required String taskId,
    required String title,
    String? description,
    @Default(TaskPriority.medium) TaskPriority priority,
    DateTime? dueDate,
  }) = BoardUpdateTaskRequested;

  const factory BoardEvent.deleteTaskRequested({
    required String taskId,
  }) = BoardDeleteTaskRequested;

  // ── assignment ──

  /// member == null -> unassign.
  const factory BoardEvent.assignTaskRequested({
    required String taskId,
    ProjectMemberEntity? member,
  }) = BoardAssignTaskRequested;

  // ── member management (board screen owns the members sheet) ──

  const factory BoardEvent.addMemberRequested({
    required String email,
    @Default(ProjectRole.member) ProjectRole role,
  }) = BoardAddMemberRequested;

  const factory BoardEvent.removeMemberRequested({
    required ProjectMemberEntity member,
  }) = BoardRemoveMemberRequested;

  // ── column management ──

  const factory BoardEvent.createColumnRequested({
    required String name,
    @Default('#94A3B8') String colorHex,
  }) = BoardCreateColumnRequested;

  const factory BoardEvent.renameColumnRequested({
    required String columnId,
    required String name,
  }) = BoardRenameColumnRequested;

  const factory BoardEvent.deleteColumnRequested({
    required String columnId,
  }) = BoardDeleteColumnRequested;

  const factory BoardEvent.actionErrorCleared() = BoardActionErrorCleared;
}
