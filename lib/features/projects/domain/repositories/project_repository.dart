import 'package:dartz/dartz.dart';
import 'package:kan_flow/core/error/failures.dart';
import 'package:kan_flow/features/projects/domain/entities/project_entity.dart';

/// Domain contract for projects.
///
/// The headline method is [watchProjects] — a REAL-TIME stream of the
/// user's project list. This is the collection version of the pattern
/// you built in auth: authStateChanges watched ONE value (the user);
/// watchProjects watches a QUERY (all projects where I'm a member).
///
/// Firestore mapping (data-layer knowledge, domain doesn't care):
///   /projects where memberIds arrayContains uid, orderBy updatedAt desc

abstract class ProjectRepository {
  /// Live stream of all projects the user belongs to.
  ///
  /// Emits a fresh List on EVERY change to ANY matching document:
  /// - a project is created / deleted
  /// - a name, member list, or taskCount changes
  /// - even changes made by OTHER users on OTHER devices
  ///
  /// Emits:
  /// - Right(List<ProjectEntity>)  on each snapshot
  /// - Left(Failure)               if the listener errors (stream stays alive)

  Stream<Either<Failure, List<ProjectEntity>>> watchProjects({
    required String userId,
  });

  /// One-time fetch of a single project (e.g. for a details screen).
  ///
  /// Left: NotFoundFailure | PermissionDeniedFailure | NetworkFailure
  Future<Either<Failure, ProjectEntity>> getProject({
    required String projectId,
  });

  /// Create a project. The creator becomes the owner and first member.
  ///
  /// Returns the created entity WITH its new Firestore id.
  /// Left: NetworkFailure | PermissionDeniedFailure

  Future<Either<Failure, ProjectEntity>> createProject({
    required String name,
    String? description,
    required String colorHex,
    required String ownerId,
    required String ownerName,
    required String ownerEmail,
    String? ownerPhotoUrl,
  });

  /// Update basic project fields. Owner/admin only (enforced in use case
  /// AND in Firestore security rules — defense in depth).
  Future<Either<Failure, ProjectEntity>> updateProject({
    required String projectId,
    String? name,
    String? description,
    bool clearDescription = false,
    String? colorHex,
  });

  /// Permanently delete a project. Owner only.
  ///
  /// Left: PermissionDeniedFailure | NotFoundFailure
  Future<Either<Failure, Unit>> deleteProject({required String projectId});

  // ──────────────────────────────────────────────────────────────
  // MEMBER MANAGEMENT
  // ──────────────────────────────────────────────────────────────

  /// Add a registered user to the project by their email.
  ///
  /// Data-layer behavior (Phase 6B):
  /// 1. Look up /users where email == [email]
  /// 2. If found, atomically arrayUnion the uid into memberIds AND the
  ///    member map into members — ONE write, both denormalized fields.
  ///
  /// Returns the updated ProjectEntity (with the new member).
  /// Left: UserNotFoundFailure   — no account with that email
  ///       DuplicateFailure      — already a member
  ///       NetworkFailure
  Future<Either<Failure, ProjectEntity>> addMemberByEmail({
    required String projectId,
    required String email,
    required ProjectRole role,
  });

  /// Remove a member. Atomically arrayRemoves from BOTH fields.
  ///
  /// Returns the updated ProjectEntity.
  /// Left: NotFoundFailure | NetworkFailure
  Future<Either<Failure, ProjectEntity>> removeMember({
    required String projectId,
    required ProjectMemberEntity member,
  });

  /// Live stream of ONE project document. Used by the board page so the
  /// members sheet and assignee picker always reflect current membership.
  ///
  /// Emits Left(NotFoundFailure) if the doc is deleted while watched.
  Stream<Either<Failure, ProjectEntity>> watchProject({
    required String projectId,
  });
}
