import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../board/domain/entities/board_entity.dart';
import '../../../board/domain/entities/task_entity.dart';
import '../../../board/domain/repositories/board_repository.dart';
import '../../../projects/domain/entities/project_entity.dart';

part 'assign_task.freezed.dart';

/// Assign (or unassign) a task to a project member.
///
/// THE CROSS-FEATURE DESIGN DECISION:
/// The assignee must be a member of the project — but membership lives in
/// the PROJECTS feature. Rather than injecting the ProjectRepository here
/// (coupling board -> projects data), the use case takes the MEMBER LIST
/// as a parameter. The caller (BoardBloc) already has the ProjectEntity
/// from navigation — data the presentation layer holds anyway.
///
/// Domain features stay decoupled at the data level; they meet only at
/// entities, which are pure Dart. (Passing `member: null` = unassign.)
///
/// Under the hood this delegates to updateTask — assignment IS a task
/// field update. The use case exists for the validation, not the write.
class AssignTaskUseCase implements UseCase<TaskEntity, AssignTaskParams> {
  final BoardRepository boardRepository;

  const AssignTaskUseCase({required this.boardRepository});

  @override
  Future<Either<Failure, TaskEntity>> call(AssignTaskParams params) async {
    final task = params.board.findTask(params.taskId);
    if (task == null) {
      return const Left(NotFoundFailure(message: 'Task not found.'));
    }

    // Unassign path: no membership check needed.
    if (params.member == null) {
      return boardRepository.updateTask(
        projectId: params.board.projectId,
        taskId: params.taskId,
        assignedToId: '',   // data layer treats '' as clear-the-field
        assignedToName: '',
      );
    }

    final member = params.member!;

    // Cross-entity validation: assignee must be on the member list.
    final isMember =
    params.projectMembers.any((m) => m.userId == member.userId);
    if (!isMember) {
      return const Left(
        InvalidDataFailure(
          message: 'That person is not a member of this project.',
        ),
      );
    }

    return boardRepository.updateTask(
      projectId: params.board.projectId,
      taskId: params.taskId,
      assignedToId: member.userId,
      assignedToName: member.name,
    );
  }
}

@freezed
abstract class AssignTaskParams with _$AssignTaskParams {
  const factory AssignTaskParams({
    required BoardEntity board,
    required String taskId,

    /// The full member list of the project (caller already holds it).
    required List<ProjectMemberEntity> projectMembers,

    /// null = unassign the task.
    ProjectMemberEntity? member,
  }) = _AssignTaskParams;
}