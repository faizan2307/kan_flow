import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/board_entity.dart';
import '../repositories/board_repository.dart';
import 'create_column.dart';

part 'rename_column.freezed.dart';

class RenameColumnUseCase implements UseCase<Unit, RenameColumnParams> {
  final BoardRepository repository;

  const RenameColumnUseCase({required this.repository});

  @override
  Future<Either<Failure, Unit>> call(RenameColumnParams params) async {
    final name = params.name.trim();
    if (name.isEmpty || name.length > CreateColumnUseCase.maxNameLength) {
      return const Left(
        InvalidDataFailure(
          message: 'Column name must be between 1 and 40 characters.',
        ),
      );
    }
    if (params.board.findColumn(params.columnId) == null) {
      return const Left(NotFoundFailure(message: 'Column not found.'));
    }

    return repository.renameColumn(
      projectId: params.board.projectId,
      columnId: params.columnId,
      name: name,
    );
  }
}

@freezed
abstract class RenameColumnParams with _$RenameColumnParams {
  const factory RenameColumnParams({
    required BoardEntity board,
    required String columnId,
    required String name,
  }) = _RenameColumnParams;
}
