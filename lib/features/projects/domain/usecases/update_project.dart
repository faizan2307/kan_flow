import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

part 'update_project.freezed.dart';

/// Edit a project's name/description/color — owner or admin only.
class UpdateProjectUseCase implements UseCase<ProjectEntity, UpdateProjectParams> {
  final ProjectRepository repository;

  const UpdateProjectUseCase({required this.repository});

  @override
  Future<Either<Failure, ProjectEntity>> call(
    UpdateProjectParams params,
  ) async {
    if (!params.project.canManageMembers(params.requestedByUserId)) {
      return const Left(
        PermissionDeniedFailure(
          message: 'Only the owner or admins can edit this project.',
        ),
      );
    }

    final name = params.name.trim();
    if (name.isEmpty || name.length > 60) {
      return const Left(
        InvalidDataFailure(message: 'Name must be between 1 and 60 characters.'),
      );
    }

    final description = params.description?.trim();

    return repository.updateProject(
      projectId: params.project.id,
      name: name,
      description: description,
      clearDescription: description == null || description.isEmpty,
      colorHex: params.colorHex,
    );
  }
}

@freezed
abstract class UpdateProjectParams with _$UpdateProjectParams {
  const factory UpdateProjectParams({
    required ProjectEntity project,
    required String name,
    String? description,
    required String colorHex,
    required String requestedByUserId,
  }) = _UpdateProjectParams;
}
