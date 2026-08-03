import 'package:flutter/material.dart';

import '../../../domain/entities/task_entity.dart';

/// One Kanban card. LongPressDraggable carries the TaskEntity as drag data;
/// DragTargets in the columns receive it.
class TaskCardWidget extends StatelessWidget {
  final TaskEntity task;
  final VoidCallback onDelete;
  final VoidCallback onTap;

  const TaskCardWidget({
    super.key,
    required this.task,
    required this.onDelete,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return LongPressDraggable<TaskEntity>(
      data: task,
      // What follows the finger:
      feedback: Material(
        color: Colors.transparent,
        child: SizedBox(
          width: 260,
          child: Opacity(opacity: 0.92, child: _CardBody(task: task)),
        ),
      ),
      // What remains in place while dragging:
      childWhenDragging: Opacity(opacity: 0.3, child: _CardBody(task: task)),
      child: GestureDetector(
        onTap: onTap,
          child: _CardBody(task: task, onDelete: onDelete)
      ),
    );
  }
}

class _CardBody extends StatelessWidget {
  final TaskEntity task;
  final VoidCallback? onDelete;

  const _CardBody({required this.task, this.onDelete});

  Color _priorityColor(BuildContext context) {
    switch (task.priority) {
      case TaskPriority.low:
        return Colors.blueGrey;
      case TaskPriority.medium:
        return Colors.blue;
      case TaskPriority.high:
        return Colors.orange;
      case TaskPriority.critical:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final priorityColor = _priorityColor(context);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Priority badge
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: priorityColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    task.priority.displayName,
                    style: theme.textTheme.labelSmall
                        ?.copyWith(color: priorityColor),
                  ),
                ),
                const Spacer(),
                if (onDelete != null)
                  SizedBox(
                    width: 28,
                    height: 28,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      iconSize: 16,
                      icon: const Icon(Icons.close),
                      tooltip: 'Delete task',
                      onPressed: onDelete,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              task.title,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            if (task.hasDueDate || task.isAssigned) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  if (task.hasDueDate) ...[
                    Icon(
                      Icons.schedule,
                      size: 14,
                      color: task.isPastDue
                          ? theme.colorScheme.error
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _formatDate(task.dueDate!),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: task.isPastDue
                            ? theme.colorScheme.error
                            : theme.colorScheme.onSurfaceVariant,
                        fontWeight:
                        task.isPastDue ? FontWeight.w600 : null,
                      ),
                    ),
                  ],
                  const Spacer(),
                  if (task.isAssigned)
                    Tooltip(
                      message: task.assignedToName ?? 'Assigned',
                      child: CircleAvatar(
                        radius: 10,
                        child: Text(
                          (task.assignedToName ?? '?')
                              .substring(0, 1)
                              .toUpperCase(),
                          style: const TextStyle(fontSize: 10),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime d) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${d.day} ${months[d.month - 1]}';
  }
}