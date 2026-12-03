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
    ).thenAnswer((_) async => const Right(unit));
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
      verifyNever(() => mockBoardRepository.moveTask(
            projectId: any(named: 'projectId'),
            taskId: any(named: 'taskId'),
            toColumnId: any(named: 'toColumnId'),
            newOrderIndex: any(named: 'newOrderIndex'),
          ));
    });

    test("unknown target column -> NotFoundFailure", () async {
      final result = await useCase(
        MoveTaskParams(
          board: makeStandardBoard(),
          taskId: 'task-1',
          toColumnId: 'ghost-column',
          dropPosition: 0,
        ),
      );
      expect(result.isLeft(), true);
    });

    test("moving into a column at its WIP limit -> InvalidDataFailure",
        () async {
      final board = makeStandardBoard(inProgressLimit: 1);
      // col-progress already has 1 task and its limit is 1.
      final result = await useCase(
        MoveTaskParams(
          board: board,
          taskId: 'task-1', // currently in col-todo
          toColumnId: 'col-progress',
          dropPosition: 0,
        ),
      );
      expect(result.isLeft(), true);
      verifyNever(() => mockBoardRepository.moveTask(
            projectId: any(named: 'projectId'),
            taskId: any(named: 'taskId'),
            toColumnId: any(named: 'toColumnId'),
            newOrderIndex: any(named: 'newOrderIndex'),
          ));
    });

    test(
        "same-column reorder is exempt from the WIP limit (count doesn't change)",
        () async {
      stubMoveUseCaseSucceed();
      final board = makeStandardBoard(inProgressLimit: 1);

      final result = await useCase(
        MoveTaskParams(
          board: board,
          taskId: 'task-4', // already in col-progress
          toColumnId: 'col-progress',
          dropPosition: 0,
        ),
      );
      expect(result.isRight(), true);
    });

    test("dropping a task at its own position is a no-op (no write)",
        () async {
      final board = makeStandardBoard(); // task-1 is alone at position 0

      final result = await useCase(
        MoveTaskParams(
          board: board,
          taskId: 'task-1',
          toColumnId: 'col-todo',
          dropPosition: 0,
        ),
      );

      expect(result.isRight(), true);
      verifyNever(() => mockBoardRepository.moveTask(
            projectId: any(named: 'projectId'),
            taskId: any(named: 'taskId'),
            toColumnId: any(named: 'toColumnId'),
            newOrderIndex: any(named: 'newOrderIndex'),
          ));
    });
  });

  group("success path", () {
    test("moving to a different column computes the append index", () async {
      stubMoveUseCaseSucceed();
      final board = makeStandardBoard(); // col-done is empty

      final result = await useCase(
        MoveTaskParams(
          board: board,
          taskId: 'task-1',
          toColumnId: 'col-done',
          dropPosition: 0,
        ),
      );

      expect(result.isRight(), true);
      verify(() => mockBoardRepository.moveTask(
            projectId: 'project-1',
            taskId: 'task-1',
            toColumnId: 'col-done',
            newOrderIndex: 1.0,
          )).called(1);
    });
  });
}
