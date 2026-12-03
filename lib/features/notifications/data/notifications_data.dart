// lib/features/notifications/data/notifications_data.dart
//
// Model + data source + repository impl. Same trio you've built four times;
// compressed into one file since each piece is small.

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

import '../../../core/error/exception.dart';
import '../../../core/error/failures.dart';
import '../domain/notifications_domain.dart';

// ============================================================================
// MODEL
// ============================================================================

class NotificationModel {
  final String id;
  final String type;
  final String title;
  final String body;
  final String projectId;
  final String projectName;
  final String? taskId;
  final bool isRead;
  final DateTime createdAt;

  const NotificationModel({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.projectId,
    required this.projectName,
    this.taskId,
    required this.isRead,
    required this.createdAt,
  });

  factory NotificationModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    if (data == null) {
      throw const FormatException('Notification document data was null');
    }
    final ts = data['createdAt'];
    return NotificationModel(
      id: doc.id,
      type: (data['type'] ?? 'generic') as String,
      title: (data['title'] ?? '') as String,
      body: (data['body'] ?? '') as String,
      projectId: (data['projectId'] ?? '') as String,
      projectName: (data['projectName'] ?? '') as String,
      taskId: data['taskId'] as String?,
      isRead: (data['isRead'] ?? false) as bool,
      createdAt: ts is Timestamp ? ts.toDate() : DateTime.now(),
    );
  }

  static Map<String, dynamic> createMap({
    required String type,
    required String title,
    required String body,
    required String projectId,
    required String projectName,
    String? taskId,
  }) {
    return {
      'type': type,
      'title': title,
      'body': body,
      'projectId': projectId,
      'projectName': projectName,
      'taskId': taskId,
      'isRead': false,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  NotificationEntity toEntity() => NotificationEntity(
    id: id,
    type: NotificationTypeX.fromString(type),
    title: title,
    body: body,
    projectId: projectId,
    projectName: projectName,
    taskId: taskId,
    isRead: isRead,
    createdAt: createdAt,
  );
}

// ============================================================================
// DATA SOURCE
// ============================================================================

abstract class NotificationRemoteDataSource {
  Stream<List<NotificationModel>> watchNotifications({required String userId});

  Future<void> createNotification({
    required String recipientUserId,
    required Map<String, dynamic> data,
  });

  Future<void> markAsRead({
    required String userId,
    required String notificationId,
  });

  Future<void> markAllAsRead({required String userId});
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final FirebaseFirestore _firestore;

  NotificationRemoteDataSourceImpl({required FirebaseFirestore firestore})
    : _firestore = firestore;

  CollectionReference<Map<String, dynamic>> _feed(String userId) =>
      _firestore.collection('users').doc(userId).collection('notifications');

  /// orderBy + limit: a feed doesn't need history forever. limit(50) caps
  /// the listener's memory/cost; older docs simply fall out of the window.
  /// (Single-collection orderBy = auto-indexed, no composite needed.)
  @override
  Stream<List<NotificationModel>> watchNotifications({required String userId}) {
    return _feed(userId)
        .orderBy('createdAt', descending: true)
        .limit(50)
        .snapshots()
        .map((snap) => snap.docs.map(NotificationModel.fromFirestore).toList());
  }

  @override
  Future<void> createNotification({
    required String recipientUserId,
    required Map<String, dynamic> data,
  }) async {
    try {
      await _feed(recipientUserId).add(data);
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to create notification',
        code: e.code,
      );
    }
  }

  @override
  Future<void> markAsRead({
    required String userId,
    required String notificationId,
  }) async {
    try {
      await _feed(userId).doc(notificationId).update({'isRead': true});
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to mark as read',
        code: e.code,
      );
    }
  }

  @override
  Future<void> markAllAsRead({required String userId}) async {
    try {
      final unread = await _feed(
        userId,
      ).where('isRead', isEqualTo: false).get();
      if (unread.docs.isEmpty) return;

      final batch = _firestore.batch();
      for (final doc in unread.docs) {
        batch.update(doc.reference, {'isRead': true});
      }
      await batch.commit();
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to mark all as read',
        code: e.code,
      );
    }
  }
}

// ============================================================================
// REPOSITORY IMPL
// ============================================================================

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDataSource remoteDataSource;

  NotificationRepositoryImpl({required this.remoteDataSource});

  @override
  Stream<Either<Failure, List<NotificationEntity>>> watchNotifications({
    required String userId,
  }) {
    return remoteDataSource
        .watchNotifications(userId: userId)
        .transform(
          StreamTransformer<
            List<NotificationModel>,
            Either<Failure, List<NotificationEntity>>
          >.fromHandlers(
            handleData: (models, sink) =>
                sink.add(Right(models.map((m) => m.toEntity()).toList())),
            handleError: (error, stackTrace, sink) =>
                sink.add(Left(_mapToFailure(error))),
          ),
        );
  }

  @override
  Future<Either<Failure, Unit>> createNotification({
    required String recipientUserId,
    required NotificationType type,
    required String title,
    required String body,
    required String projectId,
    required String projectName,
    String? taskId,
  }) async {
    try {
      await remoteDataSource.createNotification(
        recipientUserId: recipientUserId,
        data: NotificationModel.createMap(
          type: type.toFirestoreString(),
          title: title,
          body: body,
          projectId: projectId,
          projectName: projectName,
          taskId: taskId,
        ),
      );
      return const Right(unit);
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> markAsRead({
    required String userId,
    required String notificationId,
  }) async {
    try {
      await remoteDataSource.markAsRead(
        userId: userId,
        notificationId: notificationId,
      );
      return const Right(unit);
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> markAllAsRead({required String userId}) async {
    try {
      await remoteDataSource.markAllAsRead(userId: userId);
      return const Right(unit);
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  Failure _mapToFailure(Object error) {
    if (error is FirebaseFirestoreException) {
      if (error.code == 'permission-denied') {
        return const PermissionDeniedFailure();
      }
      return DataFailure(message: error.message);
    }
    return UnknownFailure(originalError: error);
  }
}
