import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/board_entity.dart';
import '../repositories/board_repository.dart';

part 'create_column.freezed.dart';

/// Add a new column at the RIGHT end of the board.
class CreateColumnUseCase implements UseCase<Unit, CreateColumnParams> {
  final BoardRepository repository;

  static const int maxNameLength = 40;

  const CreateColumnUseCase({required this.repository});

  @override
  Future<Either<Failure, Unit>> call(CreateColumnParams params) async {
    final name = params.name.trim();
    if (name.isEmpty || name.length > maxNameLength) {
      return const Left(
        InvalidDataFailure(
          message: 'Column name must be between 1 and 40 characters.',
        ),
      );
    }

    final columns = params.board.sortedColumns;
    final orderIndex =
        columns.isEmpty ? 1.0 : columns.last.orderIndex + 1.0;

    return repository.createColumn(
      projectId: params.board.projectId,
      name: name,
      colorHex: params.colorHex,
      orderIndex: orderIndex,
    );
  }
}

@freezed
abstract class CreateColumnParams with _$CreateColumnParams {
  const factory CreateColumnParams({
    required BoardEntity board,
    required String name,
    @Default('#94A3B8') String colorHex,
  }) = _CreateColumnParams;
}
