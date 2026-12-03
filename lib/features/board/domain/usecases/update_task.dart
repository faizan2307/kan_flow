import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/board_entity.dart';
import '../entities/task_entity.dart';
import '../repositories/board_repository.dart';

part 'update_task.freezed.dart';

/// Edit a task's own fields (title, description, priority, due date).
///
/// Deliberately does NOT touch columnId/orderIndex — that's [MoveTaskUseCase]'s
/// job, and assignment is [AssignTaskUseCase]'s. Keeping each mutation its
/// own use case means each has one, easy-to-read validation story.
class UpdateTaskUseCase implements UseCase<TaskEntity, UpdateTaskParams> {
  final BoardRepository repository;

  static const int maxTitleLength = 120;

  const UpdateTaskUseCase({required this.repository});

  @override
  Future<Either<Failure, TaskEntity>> call(UpdateTaskParams params) async {
    final task = params.board.findTask(params.taskId);
    if (task == null) {
      return const Left(NotFoundFailure(message: 'Task not found.'));
    }

    final title = params.title.trim();
    if (title.isEmpty || title.length > maxTitleLength) {
      return const Left(
        InvalidDataFailure(
          message: 'Task title must be between 1 and 120 characters.',
        ),
      );
    }

    final description = params.description?.trim();

    return repository.updateTask(
      projectId: params.board.projectId,
      taskId: params.taskId,
      title: title,
      description: description,
      clearDescription: description == null || description.isEmpty,
      priority: params.priority,
      dueDate: params.dueDate,
      clearDueDate: params.dueDate == null,
    );
  }
}

@freezed
abstract class UpdateTaskParams with _$UpdateTaskParams {
  const factory UpdateTaskParams({
    required BoardEntity board,
    required String taskId,
    required String title,
    String? description,
    @Default(TaskPriority.medium) TaskPriority priority,
    DateTime? dueDate,
  }) = _UpdateTaskParams;
}
