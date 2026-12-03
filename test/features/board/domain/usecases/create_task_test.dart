import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kan_flow/features/board/domain/entities/task_entity.dart';
import 'package:kan_flow/features/board/domain/repositories/board_repository.dart';
import 'package:kan_flow/features/board/domain/usecases/create_task.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/fixtures.dart';

class MockBoardRepository extends Mock implements BoardRepository {}

void main() {
  late MockBoardRepository mockBoardRepository;
  late CreateTaskUseCase useCase;

  setUpAll(() {
    // Needed because `any(named: 'priority')` below matches an enum type —
    // mocktail needs a stand-in instance to satisfy Dart's sound null safety.
    registerFallbackValue(TaskPriority.medium);
  });

  setUp(() {
    mockBoardRepository = MockBoardRepository();
    useCase = CreateTaskUseCase(repository: mockBoardRepository);
  });

  void stubCreateSucceeds() {
    when(
      () => mockBoardRepository.createTask(
        projectId: any(named: 'projectId'),
        columnId: any(named: 'columnId'),
        title: any(named: 'title'),
        description: any(named: 'description'),
        priority: any(named: 'priority'),
        orderIndex: any(named: 'orderIndex'),
        createdById: any(named: 'createdById'),
        assignedToId: any(named: 'assignedToId'),
        assignedToName: any(named: 'assignedToName'),
        dueDate: any(named: 'dueDate'),
      ),
    ).thenAnswer((_) async => Right(makeTask()));
  }

  group('validation', () {
    test('empty title -> InvalidDataFailure, repository untouched', () async {
      final result = await useCase(
        CreateTaskParams(
          board: makeStandardBoard(),
          columnId: 'col-todo',
          title: '   ',
          createdById: 'user-owner',
        ),
      );

      expect(result.isLeft(), true);
      verifyNever(() => mockBoardRepository.createTask(
            projectId: any(named: 'projectId'),
            columnId: any(named: 'columnId'),
            title: any(named: 'title'),
            priority: any(named: 'priority'),
            orderIndex: any(named: 'orderIndex'),
            createdById: any(named: 'createdById'),
          ));
    });

    test('title over 120 chars -> InvalidDataFailure', () async {
      final result = await useCase(
        CreateTaskParams(
          board: makeStandardBoard(),
          columnId: 'col-todo',
          title: 'x' * 121,
          createdById: 'user-owner',
        ),
      );

      expect(result.isLeft(), true);
    });

    test('unknown column -> NotFoundFailure', () async {
      final result = await useCase(
        CreateTaskParams(
          board: makeStandardBoard(),
          columnId: 'ghost-column',
          title: 'A valid title',
          createdById: 'user-owner',
        ),
      );

      expect(result.isLeft(), true);
    });

    test('column at WIP limit -> InvalidDataFailure', () async {
      final board = makeStandardBoard(inProgressLimit: 1);

      final result = await useCase(
        CreateTaskParams(
          board: board,
          columnId: 'col-progress', // already has 1 task, limit is 1
          title: 'One too many',
          createdById: 'user-owner',
        ),
      );

      expect(result.isLeft(), true);
    });
  });

  group('success path', () {
    test('valid input appends to the bottom of the column', () async {
      stubCreateSucceeds();
      final board = makeStandardBoard(); // col-todo has 3 tasks: 1.0, 2.0, 3.0

      final result = await useCase(
        CreateTaskParams(
          board: board,
          columnId: 'col-todo',
          title: '  New task  ',
          createdById: 'user-owner',
        ),
      );

      expect(result.isRight(), true);
      final captured = verify(
        () => mockBoardRepository.createTask(
          projectId: 'project-1',
          columnId: 'col-todo',
          title: 'New task', // trimmed
          description: any(named: 'description'),
          priority: TaskPriority.medium,
          orderIndex: captureAny(named: 'orderIndex'),
          createdById: 'user-owner',
          assignedToId: any(named: 'assignedToId'),
          assignedToName: any(named: 'assignedToName'),
          dueDate: any(named: 'dueDate'),
        ),
      ).captured;

      expect(captured.single, 4.0); // last (3.0) + 1.0
    });

    test('an empty column gets orderIndex 1.0', () async {
      stubCreateSucceeds();
      final board = makeStandardBoard(); // col-done is empty

      await useCase(
        CreateTaskParams(
          board: board,
          columnId: 'col-done',
          title: 'First in Done',
          createdById: 'user-owner',
        ),
      );

      final captured = verify(
        () => mockBoardRepository.createTask(
          projectId: any(named: 'projectId'),
          columnId: any(named: 'columnId'),
          title: any(named: 'title'),
          description: any(named: 'description'),
          priority: any(named: 'priority'),
          orderIndex: captureAny(named: 'orderIndex'),
          createdById: any(named: 'createdById'),
          assignedToId: any(named: 'assignedToId'),
          assignedToName: any(named: 'assignedToName'),
          dueDate: any(named: 'dueDate'),
        ),
      ).captured;

      expect(captured.single, 1.0);
    });
  });
}
