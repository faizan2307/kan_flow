import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/project_entity.dart';

class ProjectModel {
  final String id;
  final String name;
  final String? description;
  final String colorHex;
  final String ownerId;
  final List<String> memberIds;
  final List<ProjectMemberModel> members;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int taskCount;

  const ProjectModel({
    required this.id,
    required this.name,
    this.description,
    this.colorHex = '#6366F1',
    required this.ownerId,
    required this.memberIds,
    required this.members,
    required this.createdAt,
    required this.updatedAt,
    this.taskCount = 0,
  });

  // ──────────────────────────────────────────────────────────────
  // FIRESTORE READ
  // ──────────────────────────────────────────────────────────────

  factory ProjectModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    if (data == null) {
      throw const FormatException('Project document data was null');
    }

    return ProjectModel(
      id: doc.id,
      name: (data['name'] ?? '') as String,
      description: data['description'] as String?,
      colorHex: (data['colorHex'] ?? '#6366F1') as String,
      ownerId: (data['ownerId'] ?? '') as String,
      memberIds: List<String>.from(data['memberIds'] ?? const []),
      members: ((data['members'] ?? const []) as List)
          .map(
            (m) =>
                ProjectMemberModel.fromMap(Map<String, dynamic>.from(m as Map)),
          )
          .toList(),
      // serverTimestamp() is briefly null in latency-compensated local
      // snapshots (the write hasn't round-tripped yet) — fall back to now.
      createdAt: _toDate(data['createdAt']) ?? DateTime.now(),
      updatedAt: _toDate(data['updatedAt']) ?? DateTime.now(),
      taskCount: (data['taskCount'] ?? 0) as int,
    );
  }

  // ──────────────────────────────────────────────────────────────
  // FIRESTORE WRITE (for creation — updates use partial maps)
  // ──────────────────────────────────────────────────────────────

  /// Map for CREATING the document. Timestamps use FieldValue.serverTimestamp()
  /// so the SERVER clock decides — never the device clock (users' clocks are
  /// wrong, timezone-shifted, or manipulated).
  static Map<String, dynamic> createMap({
    required String name,
    String? description,
    required String colorHex,
    required String ownerId,
    required ProjectMemberModel ownerAsMember,
  }) {
    return {
      'name': name,
      'description': description,
      'colorHex': colorHex,
      'ownerId': ownerId,
      // Owner goes into BOTH fields in the SAME write — atomic by nature
      // of being one document write. They can never disagree.
      'memberIds': [ownerId],
      'members': [ownerAsMember.toMap()],
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
      'taskCount': 0,
    };
  }

  // ──────────────────────────────────────────────────────────────
  // DOMAIN MAPPING
  // ──────────────────────────────────────────────────────────────

  ProjectEntity toEntity() {
    return ProjectEntity(
      id: id,
      name: name,
      description: description,
      colorHex: colorHex,
      ownerId: ownerId,
      memberIds: memberIds,
      members: members.map((m) => m.toEntity()).toList(),
      createdAt: createdAt,
      updatedAt: updatedAt,
      taskCount: taskCount,
    );
  }

  static DateTime? _toDate(dynamic value) {
    if (value == null) return null;
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value is String) return DateTime.tryParse(value);
    return null;
  }
}

// ============================================================================
// PROJECT MEMBER MODEL (nested map inside the project document)
// ============================================================================

class ProjectMemberModel {
  final String userId;
  final String name;
  final String email;
  final String? photoUrl;
  final String role; // stored as string: 'owner' | 'admin' | 'member' | 'viewer'
  final DateTime joinedAt;

  const ProjectMemberModel({
    required this.userId,
    required this.name,
    required this.email,
    this.photoUrl,
    required this.role,
    required this.joinedAt,
  });

  factory ProjectMemberModel.fromMap(Map<String, dynamic> map) {
    return ProjectMemberModel(
      userId: (map['userId'] ?? '') as String,
      name: (map['name'] ?? '') as String,
      email: (map['email'] ?? '') as String,
      photoUrl: map['photoUrl'] as String?,
      role: (map['role'] ?? 'member') as String,
      joinedAt: ProjectModel._toDate(map['joinedAt']) ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'name': name,
      'email': email,
      'photoUrl': photoUrl,
      'role': role,
      // Nested maps can't use FieldValue.serverTimestamp() (it's only valid
      // at field level, not inside arrays) — so joinedAt uses a client
      // timestamp. Acceptable: it's informational, not ordering-critical.
      'joinedAt': Timestamp.fromDate(joinedAt),
    };
  }

  ProjectMemberEntity toEntity() {
    return ProjectMemberEntity(
      userId: userId,
      name: name,
      email: email,
      photoUrl: photoUrl,
      role: ProjectRoleX.fromString(role),
      joinedAt: joinedAt,
    );
  }
}
