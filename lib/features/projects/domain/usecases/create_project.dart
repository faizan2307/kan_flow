import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kan_flow/core/error/failures.dart';
import 'package:kan_flow/core/usecase/usecase.dart';
import 'package:kan_flow/features/projects/domain/entities/project_entity.dart';
import 'package:kan_flow/features/projects/domain/repositories/project_repository.dart';

part 'create_project.freezed.dart';

class CreateProjectUseCase
    implements UseCase<ProjectEntity, CreateProjectUseCaseParams> {
  final ProjectRepository repository;
  static const int minNameLength = 2;
  static const int maxNameLength = 60;

  CreateProjectUseCase({required this.repository});

  @override
  Future<Either<Failure, ProjectEntity>> call(
    CreateProjectUseCaseParams params,
  ) async {
    final name = params.name.trim();
    // Domain validation — fail fast, no network round-trip for bad input.
    if (name.length < minNameLength || name.length > maxNameLength) {
      return const Left(
        InvalidDataFailure(
          message: 'Project name must be between 2 and 60 characters.',
        ),
      );
    }
    return repository.createProject(
      name: name,
      description: params.description?.trim(),
      colorHex: params.colorHex,
      ownerId: params.ownerId,
      ownerName: params.ownerName,
      ownerEmail: params.ownerEmail,
      ownerPhotoUrl: params.ownerPhotoUrl,
    );
  }
}

@freezed
abstract class CreateProjectUseCaseParams with _$CreateProjectUseCaseParams {
  const factory CreateProjectUseCaseParams({
    required String name,
    String? description,
    @Default('#6366F1') String colorHex,
    required String ownerId,
    required String ownerName,
    required String ownerEmail,
    String? ownerPhotoUrl,
  }) = _CreateProjectUseCaseParams;
}
