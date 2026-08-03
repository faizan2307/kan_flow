import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kan_flow/core/error/failures.dart';
import 'package:kan_flow/core/usecase/usecase.dart';

import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

part 'add_member_usecase.freezed.dart';

class AddMemberUseCase implements UseCase<ProjectEntity, AddMembersParams> {
  final ProjectRepository repository;

  const AddMemberUseCase({required this.repository});

  static final _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  @override
  Future<Either<Failure, ProjectEntity>> call(AddMembersParams params) async {
    // 1. Caller permission
    if (!params.project.canManageMembers(params.requestedByUserId)) {
      return const Left(
        PermissionDeniedFailure(
          message: 'Only the owner or admins can add members.',
        ),
      );
    }

    // 2. Email shape
    final email = params.email.trim().toLowerCase();
    if (!_emailRegex.hasMatch(email)) {
      return const Left(
        InvalidDataFailure(message: 'Enter a valid email address.'),
      );
    }

    // 3. Duplicate (case-insensitive, against the live project)
    final alreadyMember = params.project.members.any(
      (m) => m.email.toLowerCase() == email,
    );
    if (alreadyMember) {
      return const Left(
        DuplicateFailure(message: 'That person is already a member.'),
      );
    }

    // 4. Owner role can't be granted via invite — one owner per project.
    if (params.role == ProjectRole.owner) {
      return const Left(
        InvalidDataFailure(message: 'A project can only have one owner.'),
      );
    }
    return repository.addMemberByEmail(
      projectId: params.project.id,
      email: params.email,
      role: params.role,
    );
  }
}

@freezed
abstract class AddMembersParams with _$AddMembersParams {
  const factory AddMembersParams({
    required ProjectEntity project,
    required String email,
    @Default(ProjectRole.member) ProjectRole role,
    required String requestedByUserId,
  }) = _AddMembersParams;
}
