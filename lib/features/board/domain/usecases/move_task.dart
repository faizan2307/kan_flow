import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kan_flow/core/error/failures.dart';
import 'package:kan_flow/features/board/domain/repositories/board_repository.dart';

import '../../../../core/usecase/usecase.dart';
import '../entities/board_entity.dart';

part 'move_task.freezed.dart';

/// The drag-and-drop brain. The UI reports only the human gesture —
/// "task X was dropped at position N in column Y" — and this use case
/// turns it into a concrete, validated write.
///
/// Domain rules enforced here:
/// - task and target column must exist on the current board
/// - target column must not be at its WIP limit (unless it's a same-column
///   reorder, which doesn't change the count)
/// - dropping at the same place is a no-op (skip the write entirely)
///
/// The fractional orderIndex is computed via the shared helper on
/// ColumnEntity, so UI previews and the actual write can never disagree.
class MoveTaskUseCase implements UseCase<Unit, MoveTaskParams> {
  final BoardRepository _repository;

  const MoveTaskUseCase({required this._repository});

  @override
  Future<Either<Failure, Unit>> call(MoveTaskParams params) async {
    final board = params.board;

    final task = board.findTask(params.taskId);
    if (task == null) {
      return const Left(NotFoundFailure(message: 'Task not found.'));
    }

    final toColumn = board.findColumn(params.toColumnId);
    if (toColumn == null) {
      return const Left(NotFoundFailure(message: 'Column not found.'));
    }

    final isSameColumn = task.columnId == params.toColumnId;

    // WIP limit only applies when the move ADDS a task to the column.
    if (!isSameColumn && toColumn.isAtCapacity) {
      return Left(
        InvalidDataFailure(
          message:
          '"${toColumn.name}" is at its limit of ${toColumn.taskLimit} tasks.',
        ),
      );
    }

    // Compute the new fractional index for the drop position.
    //
    // Same-column subtlety: the task is still IN the sorted list, so a drop
    // "below itself" must account for its own slot. Removing it first gives
    // the correct neighbor pair.
    final double newOrderIndex;
    if (isSameColumn) {
      final without = toColumn.copyWith(
        tasks: toColumn.tasks.where((t) => t.id != task.id).toList(),
      );
      newOrderIndex = without.orderIndexForInsertAt(params.dropPosition);
    } else {
      newOrderIndex = toColumn.orderIndexForInsertAt(params.dropPosition);
    }

    // No-op guard: same column, effectively same position -> skip the write.
    if (isSameColumn && newOrderIndex == task.orderIndex) {
      return const Right(unit);
    }

    return _repository.moveTask(
      projectId: board.projectId,
      taskId: params.taskId,
      toColumnId: params.toColumnId,
      newOrderIndex: newOrderIndex,
    );
  }

}

@freezed
abstract class MoveTaskParams with _$MoveTaskParams{
  const factory MoveTaskParams({
    /// The CURRENT board snapshot (the bloc has it from the stream).
    required BoardEntity board,
    required String taskId,
    required String toColumnId,

    /// Visual drop position within the target column (0 = top).
    required int dropPosition,
  }) = _MoveTaskParams;

}