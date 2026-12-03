
import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/notifications/notification_service.dart';
import '../../domain/notifications_domain.dart';

part 'notifications_bloc.freezed.dart';

// ============================================================================
// EVENTS
// ============================================================================

@freezed
sealed class NotificationsEvent with _$NotificationsEvent {
  const factory NotificationsEvent.started() = NotificationsStarted;
  const factory NotificationsEvent.feedUpdated(
      Either<Failure, List<NotificationEntity>> result,
      ) = NotificationsFeedUpdated;
  const factory NotificationsEvent.markReadRequested(String notificationId) =
  NotificationsMarkReadRequested;
  const factory NotificationsEvent.markAllReadRequested() =
  NotificationsMarkAllReadRequested;
}

// ============================================================================
// STATES
// ============================================================================

@freezed
sealed class NotificationsState with _$NotificationsState {
  const NotificationsState._();

  const factory NotificationsState.loading() = NotificationsLoading;
  const factory NotificationsState.loaded({
    required List<NotificationEntity> notifications,
  }) = NotificationsLoaded;
  const factory NotificationsState.error(String message) = NotificationsError;
}

extension NotificationsStateX on NotificationsState {
  /// Badge count for the bell icon.
  int get unreadCount => switch (this) {
    NotificationsLoaded(:final notifications) =>
    notifications.where((n) => !n.isRead).length,
    _ => 0,
  };
}

// ============================================================================
// BLOC
// ============================================================================

/// Watches MY feed and bridges NEW unread arrivals to a local notification.
///
/// THE STREAM-DIFFING TRICK:
/// Every Firestore emission is the FULL current window (last 50). Naively
/// showing a banner per unread doc would blast N banners on app open.
/// Instead we track seen IDs:
///   - first emission: record IDs, show NOTHING (it's history, not news)
///   - later emissions: docs whose ID we haven't seen AND that are unread
///     are genuinely new -> ONE local notification each
class NotificationsBloc
    extends Bloc<NotificationsEvent, NotificationsState> {
  final WatchNotificationsUseCase _watchNotifications;
  final MarkNotificationReadUseCase _markRead;
  final MarkAllNotificationsReadUseCase _markAllRead;
  final NotificationService _notificationService;
  final String userId;

  StreamSubscription? _subscription;
  Set<String>? _seenIds; // null = first emission not yet processed

  NotificationsBloc({
    required WatchNotificationsUseCase watchNotifications,
    required MarkNotificationReadUseCase markRead,
    required MarkAllNotificationsReadUseCase markAllRead,
    required NotificationService notificationService,
    required this.userId,
  })  : _watchNotifications = watchNotifications,
        _markRead = markRead,
        _markAllRead = markAllRead,
        _notificationService = notificationService,
        super(const NotificationsState.loading()) {
    on<NotificationsStarted>(_onStarted);
    on<NotificationsFeedUpdated>(_onFeedUpdated);
    on<NotificationsMarkReadRequested>(_onMarkReadRequested);
    on<NotificationsMarkAllReadRequested>(_onMarkAllReadRequested);
  }

  void _onStarted(NotificationsStarted event, Emitter emit) {
    _subscription?.cancel();
    _subscription =
        _watchNotifications(WatchNotificationsParams(userId: userId)).listen(
              (result) => add(NotificationsEvent.feedUpdated(result)),
        );
  }

  void _onFeedUpdated(
      NotificationsFeedUpdated event,
      Emitter<NotificationsState> emit,
      ) {
    event.result.fold(
          (failure) => emit(NotificationsState.error(failure.message)),
          (notifications) {
        final previouslySeen = _seenIds;
        final currentIds = notifications.map((n) => n.id).toSet();

        if (previouslySeen != null) {
          // Not the first emission: banner for genuinely new unread items.
          final fresh = notifications.where(
                (n) => !previouslySeen.contains(n.id) && !n.isRead,
          );
          for (final n in fresh) {
            _notificationService.showLocal(
              title: n.title,
              body: n.body,
              data: {
                'projectId': n.projectId,
                'projectName': n.projectName,
                if (n.taskId != null) 'taskId': n.taskId!,
              },
            );
          }
        }

        _seenIds = currentIds;
        emit(NotificationsState.loaded(notifications: notifications));
      },
    );
  }

  Future<void> _onMarkReadRequested(
      NotificationsMarkReadRequested event,
      Emitter<NotificationsState> emit,
      ) async {
    // Fire-and-forget; the stream re-emits with isRead=true.
    await _markRead(MarkNotificationReadParams(
      userId: userId,
      notificationId: event.notificationId,
    ));
  }

  Future<void> _onMarkAllReadRequested(
      NotificationsMarkAllReadRequested event,
      Emitter<NotificationsState> emit,
      ) async {
    // Fire-and-forget; the stream re-emits with every doc isRead=true.
    await _markAllRead(MarkAllNotificationsReadParams(userId: userId));
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}