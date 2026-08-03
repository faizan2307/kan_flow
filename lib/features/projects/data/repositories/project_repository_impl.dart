import 'dart:async';

import 'package:dartz/dartz.dart';

import 'package:kan_flow/core/error/failures.dart';
import 'package:kan_flow/features/projects/data/datasources/project_remote_data_source.dart';

import 'package:kan_flow/features/projects/domain/entities/project_entity.dart';

import '../../../../core/error/exception.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/repositories/project_repository.dart';
import '../models/project_model.dart';

class ProjectRepositoryImpl implements ProjectRepository {
  final ProjectRemoteDataSource projectRemoteDataSource;

  final NetworkInfo networkInfo;

  ProjectRepositoryImpl({
    required this.projectRemoteDataSource,
    required this.networkInfo,
  });

  // ──────────────────────────────────────────────────────────────
  // ONE-TIME OPERATIONS
  // ──────────────────────────────────────────────────────────────

  @override
  Future<Either<Failure, ProjectEntity>> createProject({
    required String name,
    String? description,
    required String colorHex,
    required String ownerId,
    required String ownerName,
    required String ownerEmail,
    String? ownerPhotoUrl,
  }) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      final model = await projectRemoteDataSource.createProject(
        name: name,
        description: description,
        colorHex: colorHex,
        ownerId: ownerId,
        ownerName: ownerName,
        ownerEmail: ownerEmail,
        ownerPhotoUrl: ownerPhotoUrl,
      );
      return Right(model.toEntity());
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteProject({
    required String projectId,
  }) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      await projectRemoteDataSource.deleteProject(projectId: projectId);
      return const Right(unit);
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  @override
  Future<Either<Failure, ProjectEntity>> getProject({
    required String projectId,
  }) async {
    try {
      final model = await projectRemoteDataSource.getProject(
        projectId: projectId,
      );
      return Right(model.toEntity());
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  @override
  Future<Either<Failure, ProjectEntity>> updateProject({
    required String projectId,
    String? name,
    String? description,
    String? colorHex,
  }) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      final model = await projectRemoteDataSource.updateProject(
        projectId: projectId,
        name: name,
        description: description,
        colorHex: colorHex,
      );
      return Right(model.toEntity());
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  // ──────────────────────────────────────────────────────────────
  // REAL-TIME STREAM
  // ──────────────────────────────────────────────────────────────

  @override
  Stream<Either<Failure, List<ProjectEntity>>> watchProjects({
    required String userId,
  }) {
    return projectRemoteDataSource
        .watchProjects(userId: userId)
        .transform(
          StreamTransformer<
            List<ProjectModel>,
            Either<Failure, List<ProjectEntity>>
          >.fromHandlers(
            handleData: (models, sink) {
              sink.add(Right(models.map((m) => m.toEntity()).toList()));
            },
            handleError: (error, stackTrace, sink) {
              // Same trick as auth: a thrown error becomes a Left EMISSION,
              // so the stream survives (e.g. a transient permission blip
              // doesn't kill the live list forever).
              sink.add(Left(_mapToFailure(error)));
            },
          ),
        );
  }

  // ──────────────────────────────────────────────────────────────
  // EXCEPTION -> FAILURE MAPPING
  // ──────────────────────────────────────────────────────────────

  Failure _mapToFailure(Object error) {
    if (error is FirebaseFirestoreException) {
      switch (error.code) {
        case 'permission-denied':
          return const PermissionDeniedFailure();
        case 'not-found':
          return const NotFoundFailure(message: 'Project not found.');
        case 'failed-precondition':
          // Usually a missing composite index — the message contains the
          // console link to create it. Surface it so the dev sees the link.
          return DataFailure(
            message:
                error.message ??
                'Query requires an index. Check the debug console.',
          );
        case 'unavailable':
          return const NetworkFailure();
        default:
          return DataFailure(message: error.message);
      }
    }
    if (error is SerializationException) {
      return InvalidDataFailure(message: error.message);
    }
    if (error is NetworkException) {
      return const NetworkFailure();
    }
    return UnknownFailure(originalError: error);
  }

  // ──────────────────────────────────────────────────────────────
  // ADD MEMBER BY EMAIL
  // ──────────────────────────────────────────────────────────────

  /// Orchestration lives HERE (it needs two data-source calls):
  /// 1. look up the user by email  -> UserNotFoundFailure if absent
  /// 2. build the member map (uid, name, photo from their profile)
  /// 3. arrayUnion write
  @override
  Future<Either<Failure, ProjectEntity>> addMemberByEmail({
    required String projectId,
    required String email,
    required ProjectRole role,
  }) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      // 1. Does an account with this email exist?
      final user = await projectRemoteDataSource.findUserByEmail(email: email);
      if (user == null) {
        return const Left(
          UserNotFoundFailure(
            message:
                'No KanFlow account with that email. Ask them to sign up first.',
          ),
        );
      }

      // 2. Their profile becomes the member record (denormalized).
      final member = ProjectMemberModel(
        userId: user.id,
        name: user.name,
        email: user.email,
        photoUrl: user.photoUrl,
        role: role.toFirestoreString(),
        joinedAt: DateTime.now(),
      );

      // 3. Atomic double-arrayUnion.
      final model = await projectRemoteDataSource.addMember(
        projectId: projectId,
        member: member,
      );
      return Right(model.toEntity());
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  // ──────────────────────────────────────────────────────────────
  // REMOVE MEMBER
  // ──────────────────────────────────────────────────────────────

  @override
  Future<Either<Failure, ProjectEntity>> removeMember({
    required String projectId,
    required ProjectMemberEntity member,
  }) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      final model = await projectRemoteDataSource.removeMember(
        projectId: projectId,
        memberUserId: member.userId,
      );
      return Right(model.toEntity());
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  @override
  Stream<Either<Failure, ProjectEntity>> watchProject({
    required String projectId,
  }) {
    return projectRemoteDataSource.watchProject(projectId: projectId).transform(
      StreamTransformer<ProjectModel,
          Either<Failure, ProjectEntity>>.fromHandlers(
        handleData: (model, sink) => sink.add(Right(model.toEntity())),
        handleError: (error, stackTrace, sink) =>
            sink.add(Left(_mapToFailure(error))),
      ),
    );
  }
}
