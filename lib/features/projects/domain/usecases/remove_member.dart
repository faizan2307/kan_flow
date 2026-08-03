import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

part 'remove_member.freezed.dart';

/// Remove a member — the rules are subtler than adding:
///
/// 1. The OWNER can never be removed (a project must always have one).
/// 2. Owner/admins can remove anyone (except the owner, per rule 1).
/// 3. Any member may remove THEMSELVES ("leave project") — the one case
///    where a non-admin can perform a member removal.
class RemoveMemberUseCase
    implements UseCase<ProjectEntity, RemoveMemberParams> {
  final ProjectRepository repository;

  const RemoveMemberUseCase({required this.repository});

  @override
  Future<Either<Failure, ProjectEntity>> call(
      RemoveMemberParams params,
      ) async {
    final target = params.project.roleOf(params.member.userId) != null
        ? params.member
        : null;
    if (target == null) {
      return const Left(
        NotFoundFailure(message: 'That person is not a member.'),
      );
    }

    // 1. The owner is permanent.
    if (target.userId == params.project.ownerId) {
      return const Left(
        InvalidDataFailure(message: 'The project owner cannot be removed.'),
      );
    }

    // 2 & 3. Admin removal OR self-removal (leave).
    final isSelfRemoval = params.requestedByUserId == target.userId;
    final canManage =
    params.project.canManageMembers(params.requestedByUserId);
    if (!isSelfRemoval && !canManage) {
      return const Left(PermissionDeniedFailure(
        message: 'Only the owner or admins can remove members.',
      ));
    }

    return repository.removeMember(
      projectId: params.project.id,
      member: target,
    );
  }
}

@freezed
abstract class RemoveMemberParams with _$RemoveMemberParams {
  const factory RemoveMemberParams({
    required ProjectEntity project,
    required ProjectMemberEntity member,
    required String requestedByUserId,
  }) = _RemoveMemberParams;
}