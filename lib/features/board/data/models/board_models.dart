import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/board_entity.dart';
import '../../domain/entities/task_entity.dart';

// ============================================================================
// TASK MODEL
// ============================================================================

class TaskModel {
  final String id;
  final String projectId;
  final String columnId;
  final String title;
  final String? description;
  final String priority; // 'low' | 'medium' | 'high' | 'critical'
  final double orderIndex;
  final String createdById;
  final String? assignedToId;
  final String? assignedToName;
  final DateTime? dueDate;
  final DateTime createdAt;
  final DateTime updatedAt;

  const TaskModel({
    required this.id,
    required this.projectId,
    required this.columnId,
    required this.title,
    this.description,
    required this.priority,
    required this.orderIndex,
    required this.createdById,
    this.assignedToId,
    this.assignedToName,
    this.dueDate,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TaskModel.fromFirestore(
      DocumentSnapshot<Map<String, dynamic>> doc, {
        required String projectId,
      }) {
    final data = doc.data();
    if (data == null) {
      throw const FormatException('Task document data was null');
    }
    return TaskModel(
      id: doc.id,
      projectId: projectId,
      columnId: (data['columnId'] ?? '') as String,
      title: (data['title'] ?? '') as String,
      description: data['description'] as String?,
      priority: (data['priority'] ?? 'medium') as String,
      // Firestore may hand back an int if the value has no fraction —
      // (num).toDouble() covers both.
      orderIndex: ((data['orderIndex'] ?? 0) as num).toDouble(),
      createdById: (data['createdById'] ?? '') as String,
      assignedToId: data['assignedToId'] as String?,
      assignedToName: data['assignedToName'] as String?,
      dueDate: _toDate(data['dueDate']),
      createdAt: _toDate(data['createdAt']) ?? DateTime.now(),
      updatedAt: _toDate(data['updatedAt']) ?? DateTime.now(),
    );
  }

  static Map<String, dynamic> createMap({
    required String columnId,
    required String title,
    String? description,
    required String priority,
    required double orderIndex,
    required String createdById,
    String? assignedToId,
    String? assignedToName,
    DateTime? dueDate,
  }) {
    return {
      'columnId': columnId,
      'title': title,
      'description': description,
      'priority': priority,
      'orderIndex': orderIndex,
      'createdById': createdById,
      'assignedToId': assignedToId,
      'assignedToName': assignedToName,
      'dueDate': dueDate != null ? Timestamp.fromDate(dueDate) : null,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  TaskEntity toEntity() {
    return TaskEntity(
      id: id,
      projectId: projectId,
      columnId: columnId,
      title: title,
      description: description,
      priority: TaskPriorityX.fromString(priority),
      orderIndex: orderIndex,
      createdById: createdById,
      assignedToId: assignedToId,
      assignedToName: assignedToName,
      dueDate: dueDate,
      createdAt: createdAt,
      updatedAt: updatedAt,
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
// COLUMN MODEL
// ============================================================================

class ColumnModel {
  final String id;
  final String projectId;
  final String name;
  final double orderIndex;
  final String colorHex;
  final int? taskLimit;

  const ColumnModel({
    required this.id,
    required this.projectId,
    required this.name,
    required this.orderIndex,
    this.colorHex = '#94A3B8',
    this.taskLimit,
  });

  factory ColumnModel.fromFirestore(
      DocumentSnapshot<Map<String, dynamic>> doc, {
        required String projectId,
      }) {
    final data = doc.data();
    if (data == null) {
      throw const FormatException('Column document data was null');
    }
    return ColumnModel(
      id: doc.id,
      projectId: projectId,
      name: (data['name'] ?? '') as String,
      orderIndex: ((data['orderIndex'] ?? 0) as num).toDouble(),
      colorHex: (data['colorHex'] ?? '#94A3B8') as String,
      taskLimit: data['taskLimit'] as int?,
    );
  }

  static Map<String, dynamic> createMap({
    required String name,
    required double orderIndex,
    required String colorHex,
    int? taskLimit,
  }) {
    return {
      'name': name,
      'orderIndex': orderIndex,
      'colorHex': colorHex,
      'taskLimit': taskLimit,
    };
  }

  /// Tasks are attached by the data source AFTER the merge — the model
  /// itself carries no tasks (they live in a different subcollection).
  ColumnEntity toEntity({required List<TaskEntity> tasks}) {
    return ColumnEntity(
      id: id,
      projectId: projectId,
      name: name,
      orderIndex: orderIndex,
      colorHex: colorHex,
      taskLimit: taskLimit,
      tasks: tasks,
    );
  }
}