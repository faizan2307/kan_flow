import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/board_repository.dart';

part 'delete_task.freezed.dart';

class DeleteTaskUseCase implements UseCase<Unit, DeleteTaskParams> {
  final BoardRepository boardRepository;

  const DeleteTaskUseCase({required this.boardRepository});

  @override
  Future<Either<Failure, Unit>> call(DeleteTaskParams params) {
    return boardRepository.deleteTask(
      projectId: params.projectId,
      taskId: params.taskId,
    );
  }
}

@freezed
abstract class DeleteTaskParams with _$DeleteTaskParams {
  const factory DeleteTaskParams({
    required String projectId,
    required String taskId,
  }) = _DeleteTaskParams;
}