import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../projects/presentation/pages/widgets/assignee_picker.dart';
import '../../../domain/entities/task_entity.dart';
import '../../bloc/board_bloc.dart';
import '../../bloc/board_event.dart';
import '../../bloc/board_state.dart';

/// The task's "detail screen", as a bottom sheet: edit its fields, see/change
/// who it's assigned to, or delete it. Opened by tapping a card.
class TaskDetailSheet extends StatefulWidget {
  final TaskEntity task;

  const TaskDetailSheet({super.key, required this.task});

  @override
  State<TaskDetailSheet> createState() => _TaskDetailSheetState();
}

class _TaskDetailSheetState extends State<TaskDetailSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late TaskPriority _priority;
  DateTime? _dueDate;
  bool _submitted = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task.title);
    _descriptionController =
        TextEditingController(text: widget.task.description ?? '');
    _priority = widget.task.priority;
    _dueDate = widget.task.dueDate;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _submitted = true);
    context.read<BoardBloc>().add(
      BoardEvent.updateTaskRequested(
        taskId: widget.task.id,
        title: _titleController.text,
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        priority: _priority,
        dueDate: _dueDate,
      ),
    );
  }

  Future<void> _pickDueDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? now,
      firstDate: now.subtract(const Duration(days: 365)),
      lastDate: now.add(const Duration(days: 365 * 2)),
    );
    if (picked != null) setState(() => _dueDate = picked);
  }

  void _openAssigneePicker() {
    final bloc = context.read<BoardBloc>();
    showModalBottomSheet(
      context: context,
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: AssigneePicker(task: widget.task),
      ),
    );
  }

  Future<void> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete task?'),
        content: Text('"${widget.task.title}" will be permanently deleted.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      context.read<BoardBloc>().add(
        BoardEvent.deleteTaskRequested(taskId: widget.task.id),
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final task = widget.task;

    return BlocListener<BoardBloc, BoardState>(
      // Close once OUR save completes without error.
      listenWhen: (prev, curr) =>
          _submitted &&
          curr is BoardLoaded &&
          !curr.actionInProgress &&
          curr.actionError == null,
      listener: (context, state) => Navigator.of(context).pop(),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Task details',
                          style: theme.textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete_outline,
                            color: theme.colorScheme.error),
                        tooltip: 'Delete task',
                        onPressed: _confirmDelete,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  TextFormField(
                    controller: _titleController,
                    maxLength: 120,
                    decoration: const InputDecoration(
                      labelText: 'Title',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Title is required'
                        : null,
                  ),
                  const SizedBox(height: 12),

                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Description (optional)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),

                  Wrap(
                    spacing: 8,
                    children: [
                      for (final p in TaskPriority.values)
                        ChoiceChip(
                          label: Text(p.displayName),
                          selected: _priority == p,
                          onSelected: (_) => setState(() => _priority = p),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      OutlinedButton.icon(
                        onPressed: _pickDueDate,
                        icon: const Icon(Icons.event, size: 18),
                        label: Text(_dueDate == null
                            ? 'Due date'
                            : '${_dueDate!.day}/${_dueDate!.month}/${_dueDate!.year}'),
                      ),
                      if (_dueDate != null)
                        IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: () => setState(() => _dueDate = null),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      radius: 16,
                      child: Text(
                        task.isAssigned
                            ? (task.assignedToName ?? '?')
                                .substring(0, 1)
                                .toUpperCase()
                            : '?',
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                    title: Text(
                      task.isAssigned
                          ? task.assignedToName ?? 'Assigned'
                          : 'Unassigned',
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: _openAssigneePicker,
                  ),
                  const SizedBox(height: 12),

                  BlocBuilder<BoardBloc, BoardState>(
                    builder: (context, state) {
                      final busy =
                          state is BoardLoaded && state.actionInProgress;
                      return FilledButton(
                        onPressed: busy ? null : _save,
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: busy
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2, color: Colors.white),
                              )
                            : const Text('Save changes'),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
