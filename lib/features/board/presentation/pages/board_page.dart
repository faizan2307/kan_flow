import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kan_flow/features/board/presentation/bloc/board_bloc.dart';
import 'package:kan_flow/features/board/presentation/bloc/board_state.dart';
import 'package:kan_flow/features/projects/presentation/pages/widgets/members_sheet.dart';

import '../../domain/entities/task_entity.dart';
import '../bloc/board_event.dart';

import 'widgets/board_column_widget.dart';
import 'widgets/create_task_sheet.dart';
import 'widgets/manage_columns_sheet.dart';
import 'widgets/task_detail_sheet.dart';

/// The Kanban board screen for displaying and managing project tasks in columns.
///
/// The [BoardBloc] is provided by the parent route (via `registerFactoryParam` with
/// `projectId` + `currentUser`) and initialized immediately upon navigation.
class BoardPage extends StatefulWidget {
  /// The title of the project to be displayed in the [AppBar].
  final String projectName;

  /// Creates a new instance of [BoardPage] for the given [projectName].
  const BoardPage({super.key, required this.projectName});

  @override
  State<BoardPage> createState() => _BoardPageState();
}

/// State for [BoardPage] handling filter toggles and modal bottom sheet presentations.
class _BoardPageState extends State<BoardPage> {
  /// Filter flag indicating whether only tasks assigned to the current logged-in user are active/undimmed.
  bool _myTasksOnly = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.projectName),
        actions: [
          IconButton(
            icon: Icon(
              _myTasksOnly ? Icons.person : Icons.person_outline,
              color: _myTasksOnly ? theme.colorScheme.primary : null,
            ),
            tooltip: _myTasksOnly ? 'Show all tasks' : 'Show my tasks only',
            onPressed: () => setState(() => _myTasksOnly = !_myTasksOnly),
          ),
          IconButton(
            icon: const Icon(Icons.view_column_outlined),
            tooltip: 'Manage columns',
            onPressed: () {
              final bloc = context.read<BoardBloc>();
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (_) => BlocProvider.value(
                  value: bloc,
                  child: const ManageColumnsSheet(),
                ),
              );
            },
          ),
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
                    isDimmed: _myTasksOnly
                        ? (task) => !task.isAssignedTo(
                            context.read<BoardBloc>().currentUser.id)
                        : null,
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
                    onOpenTask: (task) => _openTaskDetail(context, task),
                  ),
              ],
            ),
          };
        },
      ),
    );
  }

  /// Displays the task detail modal bottom sheet for inspecting and updating [task].
  void _openTaskDetail(BuildContext context, TaskEntity task) {
    final bloc = context.read<BoardBloc>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: TaskDetailSheet(task: task),
      ),
    );
  }

  /// Displays the task creation modal bottom sheet to add a new task to column [columnId].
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

/// Helper widget to render an error view with retry functionality when board loading fails.
class _ErrorView extends StatelessWidget {
  /// The human-readable error message to display.
  final String message;

  /// Callback triggered when the retry button is tapped.
  final VoidCallback onRetry;

  /// Constructs an [_ErrorView] with [message] and retry handler [onRetry].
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
