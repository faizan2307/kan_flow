// ============================================================================
// ENTITY
// ============================================================================

import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';

part 'notifications_domain.freezed.dart';

enum NotificationType { taskAssigned, deadlineSoon, memberAdded, generic }

extension NotificationTypeX on NotificationType {
  static NotificationType fromString(String v) {
    switch (v) {
      case 'task_assigned':
        return NotificationType.taskAssigned;
      case 'deadline_soon':
        return NotificationType.deadlineSoon;
      case 'member_added':
        return NotificationType.memberAdded;
      default:
        return NotificationType.generic;
    }
  }

  String toFirestoreString() {
    switch (this) {
      case NotificationType.taskAssigned:
        return 'task_assigned';
      case NotificationType.deadlineSoon:
        return 'deadline_soon';
      case NotificationType.memberAdded:
        return 'member_added';
      case NotificationType.generic:
        return 'generic';
    }
  }
}

@freezed
abstract class NotificationEntity with _$NotificationEntity {
  const NotificationEntity._();

  const factory NotificationEntity({
    required String id,
    required NotificationType type,
    required String title,
    required String body,
    required String projectId,
    required String projectName,
    String? taskId,
    @Default(false) bool isRead,
    required DateTime createdAt,
  }) = _NotificationEntity;
}

// ============================================================================
// REPOSITORY CONTRACT
// ============================================================================

abstract class NotificationRepository {
  /// Live feed of MY notifications, newest first (limit 50).
  Stream<Either<Failure, List<NotificationEntity>>> watchNotifications({
    required String userId,
  });

  /// Write a notification INTO ANOTHER USER's feed (assigner -> assignee).
  Future<Either<Failure, Unit>> createNotification({
    required String recipientUserId,
    required NotificationType type,
    required String title,
    required String body,
    required String projectId,
    required String projectName,
    String? taskId,
  });

  Future<Either<Failure, Unit>> markAsRead({
    required String userId,
    required String notificationId,
  });

  /// Marks every currently-unread notification in the feed as read, in one
  /// batched write.
  Future<Either<Failure, Unit>> markAllAsRead({required String userId});
}


// ============================================================================
// USE CASES
// ============================================================================

class WatchNotificationsUseCase
    implements StreamUseCase<List<NotificationEntity>, WatchNotificationsParams> {
  final NotificationRepository repository;
  const WatchNotificationsUseCase({required this.repository});

  @override
  Stream<Either<Failure, List<NotificationEntity>>> call(
      WatchNotificationsParams params,
      ) =>
      repository.watchNotifications(userId: params.userId);
}

@freezed
abstract class WatchNotificationsParams with _$WatchNotificationsParams {
  const factory WatchNotificationsParams({required String userId}) =
  _WatchNotificationsParams;
}

class CreateNotificationUseCase
    implements UseCase<Unit, CreateNotificationParams> {
  final NotificationRepository repository;
  const CreateNotificationUseCase({required this.repository});

  @override
  Future<Either<Failure, Unit>> call(CreateNotificationParams params) {
    return repository.createNotification(
      recipientUserId: params.recipientUserId,
      type: params.type,
      title: params.title,
      body: params.body,
      projectId: params.projectId,
      projectName: params.projectName,
      taskId: params.taskId,
    );
  }
}

@freezed
abstract class CreateNotificationParams with _$CreateNotificationParams {
  const factory CreateNotificationParams({
    required String recipientUserId,
    required NotificationType type,
    required String title,
    required String body,
    required String projectId,
    required String projectName,
    String? taskId,
  }) = _CreateNotificationParams;
}

class MarkNotificationReadUseCase
    implements UseCase<Unit, MarkNotificationReadParams> {
  final NotificationRepository repository;
  const MarkNotificationReadUseCase({required this.repository});

  @override
  Future<Either<Failure, Unit>> call(MarkNotificationReadParams params) {
    return repository.markAsRead(
      userId: params.userId,
      notificationId: params.notificationId,
    );
  }
}

@freezed
abstract class MarkNotificationReadParams with _$MarkNotificationReadParams {
  const factory MarkNotificationReadParams({
    required String userId,
    required String notificationId,
  }) = _MarkNotificationReadParams;
}

class MarkAllNotificationsReadUseCase
    implements UseCase<Unit, MarkAllNotificationsReadParams> {
  final NotificationRepository repository;
  const MarkAllNotificationsReadUseCase({required this.repository});

  @override
  Future<Either<Failure, Unit>> call(MarkAllNotificationsReadParams params) {
    return repository.markAllAsRead(userId: params.userId);
  }
}

@freezed
abstract class MarkAllNotificationsReadParams
    with _$MarkAllNotificationsReadParams {
  const factory MarkAllNotificationsReadParams({required String userId}) =
      _MarkAllNotificationsReadParams;
}
