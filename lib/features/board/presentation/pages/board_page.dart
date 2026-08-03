import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kan_flow/features/board/presentation/bloc/board_bloc.dart';
import 'package:kan_flow/features/board/presentation/bloc/board_state.dart';
import 'package:kan_flow/features/projects/presentation/pages/widgets/members_sheet.dart';

import '../../../projects/presentation/bloc/board_event.dart';
import '../../../projects/presentation/pages/widgets/assignee_picker.dart';

import 'widgets/board_column_widget.dart';
import 'widgets/create_task_sheet.dart';

/// The Kanban board for one project.
/// The BoardBloc is provided by the route (registerFactoryParam with
/// projectId + currentUser) and started immediately.
class BoardPage extends StatelessWidget {
  final String projectName;

  const BoardPage({super.key, required this.projectName});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(projectName),
        actions: [
          IconButton(
            icon: const Icon(Icons.group_outlined),
            tooltip: 'Members',
            onPressed: () {
              final bloc = context.read<BoardBloc>();
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (_) => BlocProvider.value(
                  value: bloc,
                  child: const MembersSheet(),
                ),
              );
            },
          ),
        ],
      ),
      body: BlocConsumer<BoardBloc, BoardState>(
        listenWhen: (prev, curr) =>
            curr is BoardLoaded && curr.actionError != null,
        listener: (context, state) {
          final message = (state as BoardLoaded).actionError!;
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: theme.colorScheme.error,
                behavior: SnackBarBehavior.floating,
              ),
            );
          context.read<BoardBloc>().add(const BoardEvent.actionErrorCleared());
        },
        builder: (context, state) {
          return switch (state) {
            BoardLoading() => const Center(child: CircularProgressIndicator()),
            BoardError(:final message) => _ErrorView(
              message: message,
              onRetry: () =>
                  context.read<BoardBloc>().add(const BoardEvent.started()),
            ),
            BoardLoaded(:final board) => ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
              children: [
                for (final column in board.sortedColumns)
                  BoardColumnWidget(
                    column: column,
                    onTaskDropped: (taskId, position) =>
                        context.read<BoardBloc>().add(
                          BoardEvent.taskDropped(
                            taskId: taskId,
                            toColumnId: column.id,
                            dropPosition: position,
                          ),
                        ),
                    onAddTask: () => _openCreateTaskSheet(context, column.id),
                    onDeleteTask: (task) => context.read<BoardBloc>().add(
                      BoardEvent.deleteTaskRequested(taskId: task.id),
                    ),
                    onOpenTask: (task) {
                      final bloc = context.read<BoardBloc>();
                      showModalBottomSheet(
                        context: context,
                        builder: (_) => BlocProvider.value(
                          value: bloc,
                          child: AssigneePicker(task: task),
                        ),
                      );
                    },
                  ),
              ],
            ),
          };
        },
      ),
    );
  }

  void _openCreateTaskSheet(BuildContext context, String columnId) {
    final bloc = context.read<BoardBloc>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: CreateTaskSheet(columnId: columnId),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_off_outlined,
              size: 56,
              color: theme.colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            OutlinedButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}
