import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kan_flow/features/board/domain/entities/task_entity.dart';

part 'board_entity.freezed.dart';

// ============================================================================
// COLUMN ENTITY
// ============================================================================

/// A Kanban column ("To Do", "In Progress", "Done").
///
/// Firestore stores columns and tasks in SEPARATE subcollections; the
/// repository merges the two streams and slots each task into its column
/// before the domain ever sees them. So by the time a ColumnEntity exists,
/// its [tasks] are already attached and sorted.

@freezed
abstract class ColumnEntity with _$ColumnEntity {
  const ColumnEntity._();

  const factory ColumnEntity({
    required String id,
    required String projectId,
    required String name,
    required double orderIndex,
    @Default('#94A3B8') String colorHex,
    int? taskLimit, // WIP limit; null = unlimited
    @Default(<TaskEntity>[]) List<TaskEntity> tasks,
  }) = _ColumnEntity;

  // ──────────────────────────────────────────────────────────────
  // BUSINESS LOGIC
  // ──────────────────────────────────────────────────────────────
  int get taskCount => tasks.length;

  bool get isAtCapacity => taskLimit != null && tasks.length >= taskLimit!;

  /// Tasks sorted by fractional orderIndex, ready to render.
  List<TaskEntity> get sortedTasks {
    final sorted = List<TaskEntity>.from(tasks);
    sorted.sort((a, b) => a.orderIndex.compareTo(b.orderIndex));
    return sorted;
  }

  /// Compute the orderIndex for dropping a task at [position] in this column.
  ///
  /// This is the fractional-ordering algorithm, kept IN THE DOMAIN so the
  /// UI and the use case share one implementation:
  /// - empty column          -> 1.0
  /// - drop at top           -> first.orderIndex - 1.0
  /// - drop at bottom        -> last.orderIndex + 1.0
  /// - drop between a and b  -> midpoint (a + b) / 2
  double orderIndexForInsertAt(int position) {
    final sorted = sortedTasks;
    if (sorted.isEmpty) return 1.0;
    if (position <= 0) return sorted.first.orderIndex - 1.0;
    if (position >= sorted.length) return sorted.last.orderIndex + 1.0;
    return (sorted[position - 1].orderIndex + sorted[position].orderIndex) / 2;
  }
}

// ============================================================================
// BOARD ENTITY — the aggregate root
// ============================================================================

/// The whole board for one project: all columns with their tasks attached.
///
/// This is an AGGREGATE ROOT: the board page consumes exactly one stream of
/// BoardEntity and renders everything from it. The UI never assembles
/// columns+tasks itself — the domain guarantees a consistent snapshot.
@freezed
abstract class BoardEntity with _$BoardEntity {
  const BoardEntity._();

  const factory BoardEntity({
    required String projectId,
    @Default(<ColumnEntity>[]) List<ColumnEntity> columns,
  }) = _BoardEntity;

  // ──────────────────────────────────────────────────────────────
  // BUSINESS LOGIC
  // ──────────────────────────────────────────────────────────────

  /// Columns sorted left-to-right for rendering.
  List<ColumnEntity> get sortedColumns {
    final sorted = List<ColumnEntity>.from(columns);
    sorted.sort((a, b) => a.orderIndex.compareTo(b.orderIndex));
    return sorted;
  }

  List<TaskEntity> get allTasks =>
      columns.expand((c) => c.tasks).toList(growable: false);

  int get totalTaskCount => allTasks.length;

  ColumnEntity? findColumn(String columnId) {
    for (final c in columns) {
      if (c.id == columnId) return c;
    }
    return null;
  }

  TaskEntity? findTask(String taskId) {
    for (final c in columns) {
      for (final t in c.tasks) {
        if (t.id == taskId) return t;
      }
    }
    return null;
  }

  /// The rightmost column is treated as the "done" column by convention.
  ColumnEntity? get finalColumn =>
      sortedColumns.isEmpty ? null : sortedColumns.last;

  /// Overdue tasks — EXCLUDING those already in the final column
  /// (the column is the status; done work can't be overdue).
  List<TaskEntity> get overdueTasks {
    final doneId = finalColumn?.id;
    return allTasks
        .where((t) => t.isPastDue && t.columnId != doneId)
        .toList(growable: false);
  }

  /// Completion = share of tasks sitting in the final column.
  double get completionPercentage {
    if (totalTaskCount == 0) return 0;
    final doneId = finalColumn?.id;
    if (doneId == null) return 0;
    final done = allTasks.where((t) => t.columnId == doneId).length;
    return done / totalTaskCount;
  }

  List<TaskEntity> tasksAssignedTo(String userId) =>
      allTasks.where((t) => t.isAssignedTo(userId)).toList(growable: false);
}
