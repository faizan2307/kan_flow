import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../domain/notifications_domain.dart';
import '../bloc/notifications_bloc.dart';

/// Bell icon with an unread badge. Lives in the projects page AppBar.
class NotificationBell extends StatelessWidget {
  const NotificationBell({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationsBloc, NotificationsState>(
      builder: (context, state) {
        final count = state.unreadCount;
        return IconButton(
          tooltip: 'Notifications',
          onPressed: () {
            final bloc = context.read<NotificationsBloc>();
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => BlocProvider.value(
                value: bloc,
                child: const NotificationsSheet(),
              ),
            );
          },
          icon: Badge(
            isLabelVisible: count > 0,
            label: Text('$count'),
            child: const Icon(Icons.notifications_outlined),
          ),
        );
      },
    );
  }
}

/// The feed. Tap an item: mark read + deep-link to its board.
class NotificationsSheet extends StatelessWidget {
  const NotificationsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
        child: BlocBuilder<NotificationsBloc, NotificationsState>(
          builder: (context, state) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Text(
                      'Notifications',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    if (state.unreadCount > 0)
                      TextButton(
                        onPressed: () => context.read<NotificationsBloc>().add(
                          const NotificationsEvent.markAllReadRequested(),
                        ),
                        child: const Text('Mark all read'),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                switch (state) {
                  NotificationsLoading() => const Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  NotificationsError(:final message) => Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(message, textAlign: TextAlign.center),
                  ),
                  NotificationsLoaded(:final notifications) =>
                    notifications.isEmpty
                        ? Padding(
                            padding: const EdgeInsets.all(32),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.notifications_none,
                                  size: 48,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  "You're all caught up",
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          )
                        : Flexible(
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: notifications.length,
                              itemBuilder: (context, i) =>
                                  _FeedTile(notification: notifications[i]),
                            ),
                          ),
                },
              ],
            );
          },
        ),
      ),
    );
  }
}

class _FeedTile extends StatelessWidget {
  final NotificationEntity notification;

  const _FeedTile({required this.notification});

  IconData get _icon => switch (notification.type) {
    NotificationType.taskAssigned => Icons.assignment_ind_outlined,
    NotificationType.deadlineSoon => Icons.alarm,
    NotificationType.memberAdded => Icons.group_add_outlined,
    NotificationType.generic => Icons.info_outline,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unread = !notification.isRead;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: unread
            ? theme.colorScheme.primary.withValues(alpha: 0.12)
            : theme.colorScheme.surfaceContainerHighest,
        child: Icon(
          _icon,
          size: 20,
          color: unread
              ? theme.colorScheme.primary
              : theme.colorScheme.onSurfaceVariant,
        ),
      ),
      title: Text(
        notification.title,
        style: theme.textTheme.bodyMedium?.copyWith(
          fontWeight: unread ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
      subtitle: Text(
        notification.body,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: unread
          ? Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary,
                shape: BoxShape.circle,
              ),
            )
          : null,
      onTap: () {
        context.read<NotificationsBloc>().add(
          NotificationsEvent.markReadRequested(notification.id),
        );
        Navigator.of(context).pop(); // close the sheet
        context.push(
          '/board/${notification.projectId}',
          extra: notification.projectName,
        );
      },
    );
  }
}
