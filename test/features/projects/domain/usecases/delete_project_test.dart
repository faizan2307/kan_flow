import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kan_flow/features/projects/domain/repositories/project_repository.dart';
import 'package:kan_flow/features/projects/domain/usecases/delete_project.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/fixtures.dart';

class MockProjectRepository extends Mock implements ProjectRepository {}

void main() {
  late MockProjectRepository mockRepository;
  late DeleteProjectUseCase useCase;

  setUp(() {
    mockRepository = MockProjectRepository();
    useCase = DeleteProjectUseCase(repository: mockRepository);
  });

  test('a non-owner cannot delete the project', () async {
    final project = makeProject(ownerId: 'user-owner');

    final result = await useCase(
      DeleteProjectParams(project: project, requestedByUserId: 'user-admin'),
    );

    expect(result.isLeft(), true);
    verifyNever(() => mockRepository.deleteProject(
        projectId: any(named: 'projectId')));
  });

  test('the owner can delete the project', () async {
    final project = makeProject(ownerId: 'user-owner');
    when(() => mockRepository.deleteProject(projectId: project.id))
        .thenAnswer((_) async => const Right(unit));

    final result = await useCase(
      DeleteProjectParams(project: project, requestedByUserId: 'user-owner'),
    );

    expect(result.isRight(), true);
    verify(() => mockRepository.deleteProject(projectId: project.id))
        .called(1);
  });
}
