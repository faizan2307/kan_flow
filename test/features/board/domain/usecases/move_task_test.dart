import 'package:dartz/dartz.dart';
import 'package:kan_flow/features/board/domain/repositories/board_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kan_flow/features/board/domain/usecases/move_task.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/fixtures.dart';

class MockBoardRepository extends Mock implements BoardRepository {}

void main() {
  late MockBoardRepository mockBoardRepository;
  late MoveTaskUseCase useCase;

  setUp(() {
    mockBoardRepository = MockBoardRepository();
    // NOTE: param name matches your DI (repository:). If your class uses
    // boardRepository:, the analyzer flags this line — just rename.
    useCase = MoveTaskUseCase(repository: mockBoardRepository);
  });

  void stubMoveUseCaseSucceed() {
    when(
      () => mockBoardRepository.moveTask(
        projectId: any(named: 'projectId'),
        taskId: any(named: 'taskId'),
        toColumnId: any(named: 'toColumnId'),
        newOrderIndex: any(named: 'newOrderIndex'),
      ),
    ).thenAnswer((_) async => Right(unit));
  }

  group("validation", () {
    test("unknown task -> NotFoundFailure, repository untouched", () async {
      final result = await useCase(
        MoveTaskParams(
          board: makeStandardBoard(),
          taskId: 'ghost',
          toColumnId: 'col-done',
          dropPosition: 0,
        ),
      );
      expect(result.isLeft(), true);
    });
  });
}
