import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../board/domain/entities/task_entity.dart';
import '../../../../board/presentation/bloc/board_bloc.dart';

import '../../../../board/presentation/bloc/board_state.dart';
import 'package:kan_flow/features/board/presentation/bloc/board_event.dart';


/// Bottom sheet to assign a task to a member (or unassign it).
/// Opened from the task card. Fires one event and closes.
class AssigneePicker extends StatelessWidget {
  final TaskEntity task;

  const AssigneePicker({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocBuilder<BoardBloc, BoardState>(
      builder: (context, state) {
        if (state is! BoardLoaded) return const SizedBox.shrink();
        final members = state.project.members;

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Assign "${task.title}"',
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),

                for (final member in members)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundImage: member.photoUrl != null
                          ? NetworkImage(member.photoUrl!)
                          : null,
                      child: member.photoUrl == null
                          ? Text(member.initials)
                          : null,
                    ),
                    title: Text(member.name),
                    trailing: task.assignedToId == member.userId
                        ? Icon(Icons.check_circle,
                        color: theme.colorScheme.primary)
                        : null,
                    onTap: () {
                      context.read<BoardBloc>().add(
                        BoardEvent.assignTaskRequested(
                          taskId: task.id,
                          member: member,
                        ),
                      );
                      Navigator.of(context).pop();
                    },
                  ),

                if (task.isAssigned) ...[
                  const Divider(),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const CircleAvatar(
                        child: Icon(Icons.person_off_outlined, size: 18)),
                    title: const Text('Unassign'),
                    onTap: () {
                      context.read<BoardBloc>().add(
                        BoardEvent.assignTaskRequested(
                          taskId: task.id,
                          member: null, // null = unassign
                        ),
                      );
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}