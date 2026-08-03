import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kan_flow/core/error/failures.dart';
import 'package:kan_flow/core/usecase/usecase.dart';
import 'package:kan_flow/features/board/domain/repositories/board_repository.dart';

import '../entities/board_entity.dart';

part 'watch_board.freezed.dart';

class WatchBoardUseCase
    implements StreamUseCase<BoardEntity, WatchBoardParams> {
  final BoardRepository _repository;

  WatchBoardUseCase({required this._repository});

  @override
  Stream<Either<Failure, BoardEntity>> call(WatchBoardParams params) =>
      _repository.watchBoard(projectId: params.projectId);
}

@freezed
abstract class WatchBoardParams with _$WatchBoardParams {
  const factory WatchBoardParams({required String projectId}) =
      _WatchBoardParams;
}
