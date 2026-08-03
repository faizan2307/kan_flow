import 'package:freezed_annotation/freezed_annotation.dart';

part "task_entity.freezed.dart";

// ============================================================================
// TASK PRIORITY
// ============================================================================

enum TaskPriority { low, medium, high, critical }

extension TaskPriorityX on TaskPriority {
  String get displayName {
    switch (this) {
      case TaskPriority.low:
        return 'Low';
      case TaskPriority.medium:
        return 'Medium';
      case TaskPriority.high:
        return 'High';
      case TaskPriority.critical:
        return 'Critical';
    }
  }

  /// For "needs attention" sorting and badge colors in the UI.
  int get weight => index; // low=0 ... critical=3

  static TaskPriority fromString(String value) {
    switch (value.toLowerCase()) {
      case 'low':
        return TaskPriority.low;
      case 'high':
        return TaskPriority.high;
      case 'critical':
        return TaskPriority.critical;
      default:
        return TaskPriority.medium;
    }
  }

  String toFirestoreString() => name;
}

// ============================================================================
// TASK ENTITY
// ============================================================================

/// A single Kanban card.
///
/// DESIGN DECISION — no separate `status` field:
/// The column IS the status. A task's state is fully expressed by which
/// column it's in (columnId). Storing a status enum alongside columnId would
/// be duplicated truth that can drift ("status says done, but it's in
/// In Progress"). If the UI needs a label, it reads the column's name.
///
/// DESIGN DECISION — orderIndex is a DOUBLE (fractional ordering):
/// To drop a card between order 1.0 and 2.0 we write 1.5 — ONE document
/// write, no re-indexing of neighbors. Midpoints can be halved ~50 times
/// before precision runs out; a rare normalization pass (re-spacing to
/// 1.0, 2.0, 3.0...) handles pathological cases.

@freezed
abstract class TaskEntity with _$TaskEntity {
  const TaskEntity._();

  const factory TaskEntity({
    required String id,
    required String projectId,
    required String columnId,
    required String title,
    String? description,
    @Default(TaskPriority.medium) TaskPriority priority,
    required double orderIndex,
    required String createdById,
    String? assignedToId,
    String? assignedToName, // denormalized for the card UI (avoid N+1 reads)
    DateTime? dueDate,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _TaskEntity;

  // ──────────────────────────────────────────────────────────────
  // BUSINESS LOGIC
  // ──────────────────────────────────────────────────────────────

  bool get isAssigned => assignedToId != null;

  bool isAssignedTo(String userId) => assignedToId == userId;

  bool get hasDueDate => dueDate != null;

  /// Overdue = past due date. (Whether "done" tasks can be overdue is a
  /// board-level question — the BoardEntity exposes overdue EXCLUDING the
  /// final column, since the column is the status.)
  bool get isPastDue {
    if (dueDate == null) return false;
    return DateTime.now().isAfter(dueDate!);
  }

  bool get isDueSoon {
    if (dueDate == null || isPastDue) return false;
    return dueDate!.difference(DateTime.now()).inHours <= 24;
  }

  bool get needsAttention => isPastDue || priority == TaskPriority.critical;
}
