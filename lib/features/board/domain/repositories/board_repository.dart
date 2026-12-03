import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/board_entity.dart';
import '../entities/task_entity.dart';

/// Domain contract for the Kanban board.
///
/// Firestore mapping (data-layer knowledge):
///   /projects/{id}/columns/{columnId}
///   /projects/{id}/tasks/{taskId}
///
/// The headline promise: [watchBoard] merges TWO live listeners (columns +
/// tasks) into ONE consistent BoardEntity stream, and [moveTask] is ATOMIC.

abstract class BoardRepository {
  /// Live stream of the assembled board.
  ///
  /// Implementation contract (Phase 4B):
  /// - listen to columns subcollection (.snapshots())
  /// - listen to tasks subcollection (.snapshots())
  /// - combineLatest the two; slot each task into its column by columnId
  /// - emit a fresh BoardEntity on EVERY change to either
  ///
  /// Emits Left(Failure) on listener errors WITHOUT closing the stream.

  Stream<Either<Failure, BoardEntity>> watchBoard({required String projectId});

  // ──────────────────────────────────────────────────────────────
  // TASKS
  // ──────────────────────────────────────────────────────────────

  /// Create a task at the given [orderIndex] within [columnId].
  /// (The caller computes the index via ColumnEntity.orderIndexForInsertAt.)
  Future<Either<Failure, TaskEntity>> createTask({
    required String projectId,
    required String columnId,
    required String title,
    String? description,
    required TaskPriority priority,
    required double orderIndex,
    required String createdById,
    String? assignedToId,
    String? assignedToName,
    DateTime? dueDate,
  });

  /// Update task fields (NOT its column/position — that's moveTask).
  ///
  /// A field left null is left UNTOUCHED, except when its matching `clear*`
  /// flag is set — that removes the field server-side (Firestore
  /// FieldValue.delete()) instead of merely skipping the write.
  Future<Either<Failure, TaskEntity>> updateTask({
    required String projectId,
    required String taskId,
    String? title,
    String? description,
    bool clearDescription = false,
    TaskPriority? priority,
    String? assignedToId,
    String? assignedToName,
    DateTime? dueDate,
    bool clearDueDate = false,
  });

  Future<Either<Failure, Unit>> deleteTask({
    required String projectId,
    required String taskId,
  });

  /// Move a task to [toColumnId] at [newOrderIndex] — ATOMICALLY.
  ///
  /// Thanks to fractional ordering this is normally a SINGLE document
  /// update (columnId + orderIndex + updatedAt), which Firestore guarantees
  /// atomic. The WriteBatch earns its keep in Phase 4B when a normalization
  /// pass must rewrite several orderIndexes together: batch = all-or-nothing.
  ///
  /// Either the task fully moves, or nothing changes. Never a half-move.

  Future<Either<Failure, Unit>> moveTask({
    required String projectId,
    required String taskId,
    required String toColumnId,
    required double newOrderIndex,
  });

  // ──────────────────────────────────────────────────────────────
  // COLUMNS
  // ──────────────────────────────────────────────────────────────

  Future<Either<Failure, Unit>> createColumn({
    required String projectId,
    required String name,
    required String colorHex,
    required double orderIndex,
  });

  Future<Either<Failure, Unit>> renameColumn({
    required String projectId,
    required String columnId,
    required String name,
  });

  /// Deletes the column AND all its tasks (batch — atomic).
  Future<Either<Failure, Unit>> deleteColumn({
    required String projectId,
    required String columnId,
  });
}
