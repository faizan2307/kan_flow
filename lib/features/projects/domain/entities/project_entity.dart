import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'project_entity.freezed.dart';

// ============================================================================
// PROJECT ROLE — authorization rules live in the domain
// ============================================================================

enum ProjectRole { owner, admin, member, viewer }

extension ProjectRoleX on ProjectRole {
  String get displayName {
    switch (this) {
      case ProjectRole.owner:
        return 'Owner';
      case ProjectRole.admin:
        return 'Admin';
      case ProjectRole.member:
        return 'Member';
      case ProjectRole.viewer:
        return 'Viewer';
    }
  }

  bool get canEditTasks =>
      this == ProjectRole.owner ||
      this == ProjectRole.admin ||
      this == ProjectRole.member;

  bool get canManageMembers =>
      this == ProjectRole.owner || this == ProjectRole.admin;

  bool get canDeleteProject => this == ProjectRole.owner;

  /// Firestore stores roles as strings — this is the single mapping point.
  static ProjectRole fromString(String value) {
    switch (value.toLowerCase()) {
      case 'owner':
        return ProjectRole.owner;
      case 'admin':
        return ProjectRole.admin;
      case 'viewer':
        return ProjectRole.viewer;
      default:
        return ProjectRole.member;
    }
  }

  String toFirestoreString() => name; // 'owner', 'admin', 'member', 'viewer'
}

// ============================================================================
// PROJECT MEMBER — a user in the context of one project
// ============================================================================

@freezed
abstract class ProjectMemberEntity with _$ProjectMemberEntity {
  const ProjectMemberEntity._();

  const factory ProjectMemberEntity({
    required String userId,
    required String name,
    required String email,
    String? photoUrl,
    required ProjectRole role,
    required DateTime joinedAt,
  }) = _ProjectMemberEntity;

  bool get isOwner => role == ProjectRole.owner;

  bool get canEditTasks => role.canEditTasks;

  bool get canManageMembers => role.canManageMembers;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2 && parts[0].isNotEmpty && parts[1].isNotEmpty) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }
}

// ============================================================================
// PROJECT ENTITY
// ============================================================================
/// Pure domain representation of a project.
///
/// DESIGN NOTES:
/// - `memberIds` is a flat list of uids, denormalized for Firestore's
///   arrayContains query ("give me projects I'm a member of").
/// - `members` carries the rich member info (name, role) for the UI.
/// - Business rules (canEdit, roleOf) live HERE, not in the UI.

@freezed
abstract class ProjectEntity with _$ProjectEntity {
  const ProjectEntity._();

  const factory ProjectEntity({
    required String id,
    required String name,
    String? description,
    @Default('#6366F1') String colorHex,
    required String ownerId,
    required List<String> memberIds,
    required List<ProjectMemberEntity> members,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default(0) int taskCount,
  }) = _ProjectEntity;

  // ──────────────────────────────────────────────────────────────
  // BUSINESS LOGIC
  // ──────────────────────────────────────────────────────────────

  bool isMember(String userId) => memberIds.contains(userId);

  ProjectRole? roleOf(String userId) {
    for (final m in members) {
      if (m.userId == userId) return m.role;
    }
    return null;
  }

  bool canEdit(String userId) => roleOf(userId)?.canEditTasks ?? false;

  bool canDelete(String userId) => ownerId == userId;

  int get memberCount => members.length;

  bool canManageMembers(String userId) =>
      roleOf(userId)?.canManageMembers ?? false;

  /// Avatar fallback: "Fest Website" -> "FW"
  String get initials {
    final words = name.trim().split(RegExp(r'\s+'));
    if (words.length >= 2 && words[0].isNotEmpty && words[1].isNotEmpty) {
      return '${words[0][0]}${words[1][0]}'.toUpperCase();
    }
    final n = name.trim();
    return n.isEmpty
        ? '?'
        : n.substring(0, n.length >= 2 ? 2 : 1).toUpperCase();
  }
}
