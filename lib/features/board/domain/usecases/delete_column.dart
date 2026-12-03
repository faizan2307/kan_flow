import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/board_entity.dart';
import '../repositories/board_repository.dart';

part 'delete_column.freezed.dart';

/// Delete a column and (per the repository's WriteBatch) every task in it.
///
/// One domain rule: a board must always keep at least one column, or the
/// "create task" flow has nowhere to put a card.
class DeleteColumnUseCase implements UseCase<Unit, DeleteColumnParams> {
  final BoardRepository repository;

  const DeleteColumnUseCase({required this.repository});

  @override
  Future<Either<Failure, Unit>> call(DeleteColumnParams params) async {
    final column = params.board.findColumn(params.columnId);
    if (column == null) {
      return const Left(NotFoundFailure(message: 'Column not found.'));
    }
    if (params.board.columns.length <= 1) {
      return const Left(
        InvalidDataFailure(message: 'A board needs at least one column.'),
      );
    }

    return repository.deleteColumn(
      projectId: params.board.projectId,
      columnId: params.columnId,
    );
  }
}

@freezed
abstract class DeleteColumnParams with _$DeleteColumnParams {
  const factory DeleteColumnParams({
    required BoardEntity board,
    required String columnId,
  }) = _DeleteColumnParams;
}
