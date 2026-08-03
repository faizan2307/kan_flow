// test/helpers/fixtures.dart
//
// Builders with sane defaults so each test constructs ONLY what it cares
// about. When an entity gains a field you update ONE builder, not 50 tests.

import 'package:kan_flow/features/board/domain/entities/board_entity.dart';
import 'package:kan_flow/features/board/domain/entities/task_entity.dart';
import 'package:kan_flow/features/projects/domain/entities/project_entity.dart';

final epoch = DateTime(2026, 1, 1);

// ═══════════════════════════════════════════════════════════════
// BOARD FIXTURES
// ═══════════════════════════════════════════════════════════════

TaskEntity makeTask({
  String id = 'task-1',
  String projectId = 'project-1',
  String columnId = 'col-todo',
  String title = 'A task',
  TaskPriority priority = TaskPriority.medium,
  double orderIndex = 1.0,
  String createdById = 'user-owner',
  String? assignedToId,
  String? assignedToName,
  DateTime? dueDate,
}) {
  return TaskEntity(
    id: id,
    projectId: projectId,
    columnId: columnId,
    title: title,
    priority: priority,
    orderIndex: orderIndex,
    createdById: createdById,
    assignedToId: assignedToId,
    assignedToName: assignedToName,
    dueDate: dueDate,
    createdAt: epoch,
    updatedAt: epoch,
  );
}

ColumnEntity makeColumn({
  String id = 'col-todo',
  String projectId = 'project-1',
  String name = 'To Do',
  double orderIndex = 1.0,
  int? taskLimit,
  List<TaskEntity> tasks = const [],
}) {
  return ColumnEntity(
    id: id,
    projectId: projectId,
    name: name,
    orderIndex: orderIndex,
    taskLimit: taskLimit,
    tasks: tasks,
  );
}

/// Standard 3-column board:
///   To Do:        task-1 @1.0, task-2 @2.0, task-3 @3.0
///   In Progress:  task-4 @1.0
///   Done:         (empty)
BoardEntity makeStandardBoard({int? inProgressLimit}) {
  return BoardEntity(
    projectId: 'project-1',
    columns: [
      makeColumn(
        id: 'col-todo',
        name: 'To Do',
        orderIndex: 1.0,
        tasks: [
          makeTask(id: 'task-1', orderIndex: 1.0),
          makeTask(id: 'task-2', orderIndex: 2.0),
          makeTask(id: 'task-3', orderIndex: 3.0),
        ],
      ),
      makeColumn(
        id: 'col-progress',
        name: 'In Progress',
        orderIndex: 2.0,
        taskLimit: inProgressLimit,
        tasks: [
          makeTask(id: 'task-4', columnId: 'col-progress', orderIndex: 1.0),
        ],
      ),
      makeColumn(id: 'col-done', name: 'Done', orderIndex: 3.0),
    ],
  );
}

// ═══════════════════════════════════════════════════════════════
// PROJECT / MEMBER FIXTURES
// ═══════════════════════════════════════════════════════════════

ProjectMemberEntity makeMember({
  String userId = 'user-member',
  String name = 'Member One',
  String email = 'member@kanflow.dev',
  String? photoUrl,
  ProjectRole role = ProjectRole.member,
}) {
  return ProjectMemberEntity(
    userId: userId,
    name: name,
    email: email,
    photoUrl: photoUrl,
    role: role,
    joinedAt: epoch,
  );
}

/// Standard project:
///   owner:  user-owner  (Owner Olive, owner@kanflow.dev)
///   admin:  user-admin  (Admin Ann,  admin@kanflow.dev)
///   member: user-member (Member One, member@kanflow.dev)
///   viewer: user-viewer (Viewer Vic, viewer@kanflow.dev)
ProjectEntity makeProject({
  String id = 'project-1',
  String name = 'Fest Website',
  String ownerId = 'user-owner',
  List<ProjectMemberEntity>? members,
  int taskCount = 0,
}) {
  final resolvedMembers = members ??
      [
        makeMember(
          userId: 'user-owner',
          name: 'Owner Olive',
          email: 'owner@kanflow.dev',
          role: ProjectRole.owner,
        ),
        makeMember(
          userId: 'user-admin',
          name: 'Admin Ann',
          email: 'admin@kanflow.dev',
          role: ProjectRole.admin,
        ),
        makeMember(
          userId: 'user-member',
          name: 'Member One',
          email: 'member@kanflow.dev',
          role: ProjectRole.member,
        ),
        makeMember(
          userId: 'user-viewer',
          name: 'Viewer Vic',
          email: 'viewer@kanflow.dev',
          role: ProjectRole.viewer,
        ),
      ];

  return ProjectEntity(
    id: id,
    name: name,
    ownerId: ownerId,
    memberIds: resolvedMembers.map((m) => m.userId).toList(),
    members: resolvedMembers,
    createdAt: epoch,
    updatedAt: epoch,
    taskCount: taskCount,
  );
}