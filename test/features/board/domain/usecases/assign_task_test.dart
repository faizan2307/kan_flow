import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kan_flow/features/board/domain/repositories/board_repository.dart';
import 'package:kan_flow/features/board/domain/usecases/assign_task.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/fixtures.dart';

class MockBoardRepository extends Mock implements BoardRepository {}

void main() {
  late MockBoardRepository mockRepository;
  late AssignTaskUseCase useCase;

  setUp(() {
    mockRepository = MockBoardRepository();
    useCase = AssignTaskUseCase(boardRepository: mockRepository);
  });

  test('unknown task -> NotFoundFailure', () async {
    final result = await useCase(
      AssignTaskParams(
        board: makeStandardBoard(),
        taskId: 'ghost',
        projectMembers: const [],
        member: makeMember(),
      ),
    );
    expect(result.isLeft(), true);
  });

  test('assignee not on the project member list -> InvalidDataFailure',
      () async {
    final board = makeStandardBoard();
    final result = await useCase(
      AssignTaskParams(
        board: board,
        taskId: 'task-1',
        projectMembers: const [], // the board's only member is missing
        member: makeMember(userId: 'not-a-member'),
      ),
    );
    expect(result.isLeft(), true);
    verifyNever(() => mockRepository.updateTask(
          projectId: any(named: 'projectId'),
          taskId: any(named: 'taskId'),
          assignedToId: any(named: 'assignedToId'),
          assignedToName: any(named: 'assignedToName'),
        ));
  });

  test('assigning to a valid member updates the task', () async {
    final board = makeStandardBoard();
    final member = makeMember(userId: 'user-member', name: 'Member One');
    when(() => mockRepository.updateTask(
          projectId: any(named: 'projectId'),
          taskId: any(named: 'taskId'),
          assignedToId: any(named: 'assignedToId'),
          assignedToName: any(named: 'assignedToName'),
        )).thenAnswer((_) async => Right(makeTask()));

    final result = await useCase(
      AssignTaskParams(
        board: board,
        taskId: 'task-1',
        projectMembers: [member],
        member: member,
      ),
    );

    expect(result.isRight(), true);
    verify(() => mockRepository.updateTask(
          projectId: 'project-1',
          taskId: 'task-1',
          assignedToId: 'user-member',
          assignedToName: 'Member One',
        )).called(1);
  });

  test('passing member: null unassigns without a membership check',
      () async {
    final board = makeStandardBoard();
    when(() => mockRepository.updateTask(
          projectId: any(named: 'projectId'),
          taskId: any(named: 'taskId'),
          assignedToId: any(named: 'assignedToId'),
          assignedToName: any(named: 'assignedToName'),
        )).thenAnswer((_) async => Right(makeTask()));

    final result = await useCase(
      AssignTaskParams(
        board: board,
        taskId: 'task-1',
        projectMembers: const [],
        member: null,
      ),
    );

    expect(result.isRight(), true);
    verify(() => mockRepository.updateTask(
          projectId: 'project-1',
          taskId: 'task-1',
          assignedToId: '',
          assignedToName: '',
        )).called(1);
  });
}
