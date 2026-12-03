import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/exception.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/board_entity.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/board_repository.dart';
import '../datasources/board_remote_data_source.dart';
import '../models/board_models.dart';

/// Fulfills the BoardRepository contract.
///
/// Its special job (beyond the usual exception->failure translation):
/// ASSEMBLING THE AGGREGATE. The data source hands over a raw
/// (columns, tasks) pair; this class slots each task into its column and
/// emits one consistent BoardEntity.
class BoardRepositoryImpl implements BoardRepository {
  final BoardRemoteDataSource boardRemoteDataSource;
  final NetworkInfo networkInfo;

  BoardRepositoryImpl({
    required this.boardRemoteDataSource,
    required this.networkInfo,
  });

  // ──────────────────────────────────────────────────────────────
  // THE ASSEMBLED LIVE BOARD
  // ──────────────────────────────────────────────────────────────

  @override
  Stream<Either<Failure, BoardEntity>> watchBoard({
    required String projectId,
  }) {
    return boardRemoteDataSource.watchBoard(projectId: projectId).transform(
      StreamTransformer<BoardSnapshot,
          Either<Failure, BoardEntity>>.fromHandlers(
        handleData: (snapshot, sink) {
          sink.add(Right(_assemble(projectId, snapshot)));
        },
        handleError: (error, stackTrace, sink) {
          // Same resilience pattern as auth & projects: errors become Left
          // emissions, the stream stays alive.
          sink.add(Left(_mapToFailure(error)));
        },
      ),
    );
  }

  /// Slot tasks into their columns — the aggregate assembly.
  ///
  /// O(tasks + columns): group tasks by columnId in one pass, then attach.
  /// Tasks referencing a deleted/unknown column are dropped (they'll be
  /// cleaned up by deleteColumn's batch; a momentary race between the two
  /// listeners can surface one — dropping it is the safe render choice).
  BoardEntity _assemble(String projectId, BoardSnapshot snapshot) {
    final tasksByColumn = <String, List<TaskEntity>>{};
    for (final taskModel in snapshot.tasks) {
      tasksByColumn
          .putIfAbsent(taskModel.columnId, () => [])
          .add(taskModel.toEntity());
    }

    final columns = snapshot.columns
        .map((c) => c.toEntity(tasks: tasksByColumn[c.id] ?? const []))
        .toList();

    return BoardEntity(projectId: projectId, columns: columns);
  }

  // ──────────────────────────────────────────────────────────────
  // TASKS
  // ──────────────────────────────────────────────────────────────

  @override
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
  }) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      final model = await boardRemoteDataSource.createTask(
        projectId: projectId,
        taskMap: TaskModel.createMap(
          columnId: columnId,
          title: title,
          description: description,
          priority: priority.toFirestoreString(),
          orderIndex: orderIndex,
          createdById: createdById,
          assignedToId: assignedToId,
          assignedToName: assignedToName,
          dueDate: dueDate,
        ),
      );
      return Right(model.toEntity());
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  @override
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
  }) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      final model = await boardRemoteDataSource.updateTask(
        projectId: projectId,
        taskId: taskId,
        updates: {
          if (title != null) 'title': title,
          if (clearDescription)
            'description': FieldValue.delete()
          else if (description != null)
            'description': description,
          if (priority != null) 'priority': priority.toFirestoreString(),
          if (assignedToId != null)
            'assignedToId':
            assignedToId.isEmpty ? FieldValue.delete() : assignedToId,
          if (assignedToName != null)
            'assignedToName':
            assignedToName.isEmpty ? FieldValue.delete() : assignedToName,
          if (clearDueDate)
            'dueDate': FieldValue.delete()
          else if (dueDate != null)
            'dueDate': dueDate,
        },
      );
      return Right(model.toEntity());
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteTask({
    required String projectId,
    required String taskId,
  }) async {
    try {
      await boardRemoteDataSource.deleteTask(
        projectId: projectId,
        taskId: taskId,
      );
      return const Right(unit);
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> moveTask({
    required String projectId,
    required String taskId,
    required String toColumnId,
    required double newOrderIndex,
  }) async {
    try {
      await boardRemoteDataSource.moveTask(
        projectId: projectId,
        taskId: taskId,
        toColumnId: toColumnId,
        newOrderIndex: newOrderIndex,
      );
      return const Right(unit);
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  // ──────────────────────────────────────────────────────────────
  // COLUMNS
  // ──────────────────────────────────────────────────────────────

  @override
  Future<Either<Failure, Unit>> createColumn({
    required String projectId,
    required String name,
    required String colorHex,
    required double orderIndex,
  }) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      await boardRemoteDataSource.createColumn(
        projectId: projectId,
        columnMap: ColumnModel.createMap(
          name: name,
          orderIndex: orderIndex,
          colorHex: colorHex,
        ),
      );
      return const Right(unit);
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> renameColumn({
    required String projectId,
    required String columnId,
    required String name,
  }) async {
    try {
      await boardRemoteDataSource.renameColumn(
        projectId: projectId,
        columnId: columnId,
        name: name,
      );
      return const Right(unit);
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteColumn({
    required String projectId,
    required String columnId,
  }) async {
    try {
      await boardRemoteDataSource.deleteColumn(
        projectId: projectId,
        columnId: columnId,
      );
      return const Right(unit);
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  // ──────────────────────────────────────────────────────────────
  // EXCEPTION -> FAILURE
  // ──────────────────────────────────────────────────────────────

  Failure _mapToFailure(Object error) {
    if (error is FirebaseFirestoreException) {
      switch (error.code) {
        case 'permission-denied':
          return const PermissionDeniedFailure();
        case 'not-found':
          return const NotFoundFailure(message: 'Not found.');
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
}