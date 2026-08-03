import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../core/error/exception.dart';
import '../models/board_models.dart';

/// Raw board data assembled from TWO live listeners.
/// The data source returns this pair; the repository turns it into a
/// BoardEntity (slotting tasks into columns).
class BoardSnapshot {
  final List<ColumnModel> columns;
  final List<TaskModel> tasks;

  const BoardSnapshot({required this.columns, required this.tasks});
}

abstract class BoardRemoteDataSource {
  /// Merged live stream: emits whenever EITHER columns or tasks change.
  Stream<BoardSnapshot> watchBoard({required String projectId});

  Future<TaskModel> createTask({
    required String projectId,
    required Map<String, dynamic> taskMap,
  });

  Future<TaskModel> updateTask({
    required String projectId,
    required String taskId,
    required Map<String, dynamic> updates,
  });

  Future<void> deleteTask({required String projectId, required String taskId});

  /// Single doc update — atomic by nature. This is all a normal drag needs
  /// thanks to fractional ordering.
  Future<void> moveTask({
    required String projectId,
    required String taskId,
    required String toColumnId,
    required double newOrderIndex,
  });

  Future<void> createColumn({
    required String projectId,
    required Map<String, dynamic> columnMap,
  });

  Future<void> renameColumn({
    required String projectId,
    required String columnId,
    required String name,
  });

  /// Deletes the column doc AND every task in it — one atomic WriteBatch.
  Future<void> deleteColumn({
    required String projectId,
    required String columnId,
  });
}

class BoardRemoteDataSourceImpl implements BoardRemoteDataSource {
  final FirebaseFirestore _firestore;

  BoardRemoteDataSourceImpl({required FirebaseFirestore firestore})
    : _firestore = firestore;

  CollectionReference<Map<String, dynamic>> _columns(String projectId) =>
      _firestore.collection('projects').doc(projectId).collection('columns');

  CollectionReference<Map<String, dynamic>> _tasks(String projectId) =>
      _firestore.collection('projects').doc(projectId).collection('tasks');

  // ──────────────────────────────────────────────────────────────
  // THE MERGED STREAM — the centerpiece of this feature
  // ──────────────────────────────────────────────────────────────

  /// Two independent listeners, combined with RxDart's CombineLatestStream:
  ///
  ///   columns.snapshots() ─┐
  ///                        ├─ combineLatest ─> BoardSnapshot
  ///   tasks.snapshots()  ──┘
  ///
  /// combineLatest semantics (exactly what a board needs):
  /// - waits until BOTH streams have emitted at least once
  ///   (no board without its columns)
  /// - then re-emits the COMBINED latest pair whenever EITHER side changes
  ///   (a task edit re-emits with the current columns; a column rename
  ///   re-emits with the current tasks)
  ///
  /// No orderBy on the queries: sorting by fractional orderIndex happens
  /// in the domain (sortedColumns/sortedTasks). Bonus: no composite index
  /// needed for these listeners.
  @override
  Stream<BoardSnapshot> watchBoard({required String projectId}) {
    final columnsStream = _columns(projectId).snapshots().map(
      (snap) => snap.docs
          .map((d) => ColumnModel.fromFirestore(d, projectId: projectId))
          .toList(),
    );

    final tasksStream = _tasks(projectId).snapshots().map(
      (snap) => snap.docs
          .map((d) => TaskModel.fromFirestore(d, projectId: projectId))
          .toList(),
    );

    return CombineLatestStream.combine2<
      List<ColumnModel>,
      List<TaskModel>,
      BoardSnapshot
    >(
      columnsStream,
      tasksStream,
      (columns, tasks) => BoardSnapshot(columns: columns, tasks: tasks),
    );
  }

  // ──────────────────────────────────────────────────────────────
  // TASK OPERATIONS
  // ──────────────────────────────────────────────────────────────

  @override
  Future<TaskModel> createTask({
    required String projectId,
    required Map<String, dynamic> taskMap,
  }) async {
    try {
      // final ref = await _tasks(projectId).add(taskMap);
      // final doc = await ref.get();
      // return TaskModel.fromFirestore(doc, projectId: projectId);
      final taskRef = _tasks(projectId).doc(); // mint id client-side
      final projectRef = _firestore.collection('projects').doc(projectId);

      final batch = _firestore.batch();
      batch.set(taskRef, taskMap);
      batch.update(projectRef, {
        'taskCount': FieldValue.increment(1),
        'updatedAt': FieldValue.serverTimestamp(),
        // bonus: project bubbles up the list
      });
      await batch.commit();

      final doc = await taskRef.get();
      return TaskModel.fromFirestore(doc, projectId: projectId);
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to create task',
        code: e.code,
      );
    }
  }

  @override
  Future<TaskModel> updateTask({
    required String projectId,
    required String taskId,
    required Map<String, dynamic> updates,
  }) async {
    try {
      await _tasks(projectId).doc(taskId).update({
        ...updates,
        'updatedAt': FieldValue.serverTimestamp(),
      });
      final doc = await _tasks(projectId).doc(taskId).get();
      return TaskModel.fromFirestore(doc, projectId: projectId);
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to update task',
        code: e.code,
      );
    }
  }

  @override
  Future<void> deleteTask({
    required String projectId,
    required String taskId,
  }) async {
    try {
      // await _tasks(projectId).doc(taskId).delete();
      final batch = _firestore.batch();
      batch.delete(_tasks(projectId).doc(taskId));
      batch.update(_firestore.collection('projects').doc(projectId), {
        'taskCount': FieldValue.increment(-1),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      await batch.commit();
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to delete task',
        code: e.code,
      );
    }
  }

  // ──────────────────────────────────────────────────────────────
  // MOVE — a single atomic document update
  // ──────────────────────────────────────────────────────────────

  @override
  Future<void> moveTask({
    required String projectId,
    required String taskId,
    required String toColumnId,
    required double newOrderIndex,
  }) async {
    try {
      // Fractional ordering means a move touches ONE document.
      // A single-doc update is atomic by definition — no batch needed for
      // the normal path. (Normalization, the rare re-spacing pass, is where
      // WriteBatch matters — see deleteColumn below for the batch pattern.)
      await _tasks(projectId).doc(taskId).update({
        'columnId': toColumnId,
        'orderIndex': newOrderIndex,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to move task',
        code: e.code,
      );
    }
  }

  // ──────────────────────────────────────────────────────────────
  // COLUMN OPERATIONS
  // ──────────────────────────────────────────────────────────────

  @override
  Future<void> createColumn({
    required String projectId,
    required Map<String, dynamic> columnMap,
  }) async {
    try {
      await _columns(projectId).add(columnMap);
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to create column',
        code: e.code,
      );
    }
  }

  @override
  Future<void> renameColumn({
    required String projectId,
    required String columnId,
    required String name,
  }) async {
    try {
      await _columns(projectId).doc(columnId).update({'name': name});
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to rename column',
        code: e.code,
      );
    }
  }

  // ──────────────────────────────────────────────────────────────
  // DELETE COLUMN — the WriteBatch showcase
  // ──────────────────────────────────────────────────────────────

  /// Deleting a column must also delete its tasks. Two requirements:
  /// 1. Find the tasks (query by columnId)
  /// 2. Delete column + all tasks ALL-OR-NOTHING (no orphaned tasks if the
  ///    app dies mid-way)
  ///
  /// WriteBatch: queue up to 500 writes, commit() applies them atomically.
  @override
  Future<void> deleteColumn({
    required String projectId,
    required String columnId,
  }) async {
    try {
      final tasksInColumn = await _tasks(
        projectId,
      ).where('columnId', isEqualTo: columnId).get();

      final batch = _firestore.batch();
      for (final doc in tasksInColumn.docs) {
        batch.delete(doc.reference);
      }
      batch.delete(_columns(projectId).doc(columnId));
      batch.update(_firestore.collection('projects').doc(projectId), {
        'taskCount': FieldValue.increment(-tasksInColumn.docs.length),
      });
      await batch.commit(); // atomic: all deletes or none
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to delete column',
        code: e.code,
      );
    }
  }
}
