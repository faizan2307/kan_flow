import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kan_flow/features/projects/presentation/bloc/projects_bloc.dart';
import 'package:kan_flow/features/projects/presentation/bloc/projects_state.dart';
import 'package:kan_flow/features/projects/presentation/pages/widgets/create_project_sheet.dart';
import 'package:kan_flow/features/projects/presentation/pages/widgets/edit_project_sheet.dart';
import 'package:kan_flow/features/projects/presentation/pages/widgets/project_card.dart';

import '../../../../core/theme/theme_cubit.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';
import '../../../notifications/presentation/widgets/notification_widgets.dart';
import '../../domain/entities/project_entity.dart';
import '../bloc/projects_event.dart';

/// The real /home — a live list of the user's projects.
///
/// The ProjectsBloc is provided by the ROUTE (see app_router changes in the
/// guide), constructed with the current user from AuthBloc.

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Projects'),
        actions: [
          const NotificationBell(),
          BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, mode) => IconButton(
              tooltip: 'Toggle theme (currently ${mode.name})',
              icon: Icon(switch (mode) {
                ThemeMode.light => Icons.light_mode_outlined,
                ThemeMode.dark => Icons.dark_mode_outlined,
                ThemeMode.system => Icons.brightness_auto_outlined,
              }),
              onPressed: () => context.read<ThemeCubit>().cycle(),
            ),
          ),
          IconButton(
            tooltip: 'Sign out',
            icon: const Icon(Icons.logout),
            onPressed: () => context.read<AuthBloc>().add(
              const AuthEvent.signOutRequested(),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openCreateSheet(context),
        icon: const Icon(Icons.add),
        label: const Text('New project'),
      ),
      body: BlocConsumer<ProjectsBloc, ProjectsState>(
        listenWhen: (prev, curr) =>
            curr is ProjectsLoaded && curr.actionError != null,
        listener: (context, state) {
          final message = (state as ProjectsLoaded).actionError!;
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: theme.colorScheme.error,
                behavior: SnackBarBehavior.floating,
              ),
            );
          context.read<ProjectsBloc>().add(
            const ProjectsEvent.actionErrorCleared(),
          );
        },
        builder: (context, state) {
          return switch (state) {
            ProjectsLoading() => const Center(
              child: CircularProgressIndicator(),
            ),

            ProjectsLoaded(:final projects) =>
              projects.isEmpty
                  ? _EmptyView(onCreate: () => _openCreateSheet(context))
                  : RefreshIndicator(
                      // Pull-to-refresh is a no-op with live streams, but users
                      // expect the gesture; give it a satisfying settle.
                      onRefresh: () async =>
                          Future.delayed(const Duration(milliseconds: 400)),
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                        itemCount: projects.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final project = projects[index];
                          return ProjectCard(
                            project: project,
                            currentUserId: context
                                .read<ProjectsBloc>()
                                .currentUser
                                .id,
                            onDelete: () => _confirmDelete(context, project),
                            onEdit: () => _openEditSheet(context, project),
                            onTap: () => context.push(
                              '/board/${project.id}',
                              extra: project.name,
                            ),
                          );
                        },
                      ),
                    ),
            ProjectsError(:final message) => _StreamErrorView(
              message: message,
              onRetry: () {
                final user = context.read<ProjectsBloc>().currentUser;
                context.read<ProjectsBloc>().add(
                  ProjectsEvent.started(userId: user.id),
                );
              },
            ),
          };
        },
      ),
    );
  }

  void _openCreateSheet(BuildContext context) {
    final bloc = context.read<ProjectsBloc>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => BlocProvider.value(
        // The sheet is a NEW route subtree — re-provide the same bloc
        // instance so the sheet can read it.
        value: bloc,
        child: const CreateProjectSheet(),
      ),
    );
  }

  void _openEditSheet(BuildContext context, ProjectEntity project) {
    final bloc = context.read<ProjectsBloc>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: EditProjectSheet(project: project),
      ),
    );
  }

  void _confirmDelete(BuildContext context, ProjectEntity project) {
    final bloc = context.read<ProjectsBloc>();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete project?'),
        content: Text(
          '"${project.name}" and all its tasks will be permanently deleted.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () {
              Navigator.of(dialogContext).pop();
              bloc.add(ProjectsEvent.deleteRequested(project: project));
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  final VoidCallback onCreate;

  const _EmptyView({required this.onCreate});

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
              Icons.view_kanban_outlined,
              size: 72,
              color: theme.colorScheme.primary.withValues(alpha: 0.4),
            ),
            const SizedBox(height: 16),
            Text(
              'No projects yet',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Create your first project and invite your team.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onCreate,
              icon: const Icon(Icons.add),
              label: const Text('Create project'),
            ),
          ],
        ),
      ),
    );
  }
}

class _StreamErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _StreamErrorView({required this.message, required this.onRetry});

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
