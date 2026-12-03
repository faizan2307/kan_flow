import 'package:flutter/material.dart';

import '../../../domain/entities/board_entity.dart';
import '../../../domain/entities/task_entity.dart';
import 'task_card.dart';

/// One Kanban column with POSITION-AWARE drop zones.
///
/// Layout inside the column's task list:
///
///   [DropZone 0]      <- drop here = position 0 (top)
///   [Task card A]
///   [DropZone 1]      <- between A and B
///   [Task card B]
///   [DropZone 2]      <- bottom (also the big empty area below)
///
/// Each zone is a DragTarget<TaskEntity> that reports its position index.
/// The zones are thin (8px) normally and expand with a highlight while a
/// drag hovers, so precision-dropping between cards feels natural.
class BoardColumnWidget extends StatelessWidget {
  final ColumnEntity column;

  /// (taskId, dropPosition) -> bloc event. Column identity is implicit.
  final void Function(String taskId, int dropPosition) onTaskDropped;
  final VoidCallback onAddTask;
  final void Function(TaskEntity task) onDeleteTask;
  final void Function(TaskEntity task) onOpenTask;

  /// Optional "is this task dimmed" predicate (e.g. a "my tasks" filter).
  /// Dimming rather than removing keeps every task in place — dropzone
  /// positions are indices into this SAME list the move use case reasons
  /// about, so filtering the list out from under drag-and-drop would
  /// silently compute wrong order indexes.
  final bool Function(TaskEntity task)? isDimmed;

  const BoardColumnWidget({
    super.key,
    required this.column,
    required this.onTaskDropped,
    required this.onAddTask,
    required this.onDeleteTask,
    required this.onOpenTask,
    this.isDimmed,
  });

  Color get _accent {
    final hex = column.colorHex.replaceFirst('#', '');
    return Color(int.parse('FF$hex', radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tasks = column.sortedTasks;

    return Container(
      width: 280,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          // ── Column header ──
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 8, 8),
            child: Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration:
                  BoxDecoration(color: _accent, shape: BoxShape.circle),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    column.name,
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w700),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text('${column.taskCount}',
                      style: theme.textTheme.labelSmall),
                ),
                IconButton(
                  icon: const Icon(Icons.add, size: 20),
                  tooltip: 'Add task',
                  onPressed: onAddTask,
                ),
              ],
            ),
          ),

          // ── Task list with interleaved drop zones ──
          // CustomScrollView + SliverFillRemaining (not a plain ListView) so
          // the trailing catch-all zone stretches to cover ALL leftover
          // space in the column, not just a fixed strip below it. A bare
          // ListView only makes its actual content hit-testable, so a
          // sparsely-populated column (e.g. "In Progress"/"Done") would have
          // a big dead area in the middle that silently rejected drops.
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        if (index.isEven) {
                          // Even indexes are drop zones; zone position = index ~/ 2.
                          return _DropZone(
                            position: index ~/ 2,
                            onAccepted: onTaskDropped,
                          );
                        }
                        final task = tasks[index ~/ 2];
                        final position = index ~/ 2;
                        return DragTarget<TaskEntity>(
                          onWillAcceptWithDetails: (d) => d.data.id != task.id, // not onto itself
                          onAcceptWithDetails: (d) => onTaskDropped(d.data.id, position),
                          builder: (context, candidates, _) {
                            return Container(
                              decoration: candidates.isNotEmpty
                                  ? BoxDecoration(
                                border: Border(
                                  top: BorderSide(
                                    color: Theme.of(context).colorScheme.primary,
                                    width: 3,
                                  ),
                                ),
                              )
                                  : null,
                              child: Opacity(
                                opacity: (isDimmed?.call(task) ?? false)
                                    ? 0.35
                                    : 1.0,
                                child: TaskCardWidget(
                                  task: task,
                                  onDelete: () => onDeleteTask(task),
                                  onTap: () => onOpenTask(task),
                                ),
                              ),
                            );
                          },
                        );
                      },
                      // zones (tasks) + cards (tasks) interleaved; the
                      // trailing append zone lives in SliverFillRemaining below.
                      childCount: tasks.length * 2,
                    ),
                  ),
                ),
                // ── Fills all remaining space: drop anywhere below/around = append ──
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(10, 0, 10, 4),
                    child: _DropZone(
                      position: tasks.length,
                      onAccepted: onTaskDropped,
                      minHeight: 80,
                      showHint: tasks.isEmpty,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A DragTarget representing ONE insert position in the column.
class _DropZone extends StatelessWidget {
  final int position;
  final void Function(String taskId, int dropPosition) onAccepted;
  final double minHeight;
  final bool showHint;

  const _DropZone({
    required this.position,
    required this.onAccepted,
    this.minHeight = 8,
    this.showHint = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DragTarget<TaskEntity>(
      // Accept anything; invalid drops (same spot) are no-ops in the use case.
      onWillAcceptWithDetails: (_) => true,
      onAcceptWithDetails: (details) =>
          onAccepted(details.data.id, position),
      builder: (context, candidates, rejected) {
        final isHovering = candidates.isNotEmpty;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          height: isHovering ? 44 : minHeight,
          margin: const EdgeInsets.symmetric(vertical: 1),
          decoration: BoxDecoration(
            color: isHovering
                ? theme.colorScheme.primary.withValues(alpha: 0.10)
                : Colors.transparent,
            border: isHovering
                ? Border.all(
                color: theme.colorScheme.primary.withValues(alpha: 0.5))
                : null,
            borderRadius: BorderRadius.circular(8),
          ),
          child: showHint && !isHovering
              ? Center(
            child: Text(
              'Drop tasks here',
              style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant),
            ),
          )
              : null,
        );
      },
    );
  }
}