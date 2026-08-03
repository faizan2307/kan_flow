import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kan_flow/features/board/domain/repositories/board_repository.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/board_entity.dart';
import '../entities/task_entity.dart';

part 'create_task.freezed.dart';
/// Create a task at the BOTTOM of a column.
///
/// Domain rules enforced here (before any network call):
/// - title must be 1-120 chars
/// - the target column must exist on the board
/// - the column must not be at its WIP limit
///
/// The orderIndex is computed from the CURRENT board (append = last + 1.0)
/// via the shared fractional-ordering helper on ColumnEntity.
class CreateTaskUseCase implements UseCase<TaskEntity, CreateTaskParams> {
  final BoardRepository _repository;

  static const int maxTitleLength = 120;

  CreateTaskUseCase({required this._repository});

  @override
  Future<Either<Failure, TaskEntity>> call(CreateTaskParams params) async {
    final title = params.title.trim();
    if (title.isEmpty || title.length > maxTitleLength) {
      return const Left(
        InvalidDataFailure(
          message: 'Task title must be between 1 and 120 characters.',
        ),
      );
    }
    final column = params.board.findColumn(params.columnId);
    if (column == null) {
      return const Left(NotFoundFailure(message: 'Column not found.'));
    }
    if (column.isAtCapacity) {
      return Left(
        InvalidDataFailure(
          message:
              '"${column.name}" is at its limit of ${column.taskLimit} tasks.',
        ),
      );
    }

    // Append to the bottom of the column.
    final orderIndex = column.orderIndexForInsertAt(column.taskCount);

    return _repository.createTask(
      projectId: params.board.projectId,
      columnId: params.columnId,
      title: title,
      description: params.description?.trim(),
      priority: params.priority,
      orderIndex: orderIndex,
      createdById: params.createdById,
      assignedToId: params.assignedToId,
      assignedToName: params.assignedToName,
      dueDate: params.dueDate,
    );
  }
}

@freezed
abstract class CreateTaskParams with _$CreateTaskParams {
  const factory CreateTaskParams({
    required BoardEntity board,
    required String columnId,
    required String title,
    String? description,
    @Default(TaskPriority.medium) TaskPriority priority,
    required String createdById,
    String? assignedToId,
    String? assignedToName,
    DateTime? dueDate,
  }) = _CreateTaskParams;
}
