import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

part 'delete_project.freezed.dart';

/// Delete a project — OWNER ONLY.
///
/// This use case demonstrates a domain-level authorization check:
/// we receive the full ProjectEntity (the caller already has it from the
/// live list) and verify ownership BEFORE touching the repository.
///
/// Firestore security rules enforce the same thing server-side.
/// Client check = good UX (instant feedback); server rule = actual security.
class DeleteProjectUseCase implements UseCase<Unit, DeleteProjectParams> {
  final ProjectRepository repository;

  const DeleteProjectUseCase({required this.repository});

  @override
  Future<Either<Failure, Unit>> call(DeleteProjectParams params) async {
    if (!params.project.canDelete(params.requestedByUserId)) {
      return const Left(
        PermissionDeniedFailure(
          message: 'Only the project owner can delete a project.',
        ),
      );
    }

    return repository.deleteProject(projectId: params.project.id);
  }
}

@freezed
abstract class DeleteProjectParams with _$DeleteProjectParams {
  const factory DeleteProjectParams({
    required ProjectEntity project,
    required String requestedByUserId,
  }) = _DeleteProjectParams;
}