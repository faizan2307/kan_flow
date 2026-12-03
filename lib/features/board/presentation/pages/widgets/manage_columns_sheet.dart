import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/board_entity.dart';
import '../../bloc/board_bloc.dart';
import '../../bloc/board_event.dart';
import '../../bloc/board_state.dart';

/// Add, rename or delete columns. Deleting a non-empty column warns that its
/// tasks go with it (the repository cascades the delete in one WriteBatch).
class ManageColumnsSheet extends StatefulWidget {
  const ManageColumnsSheet({super.key});

  @override
  State<ManageColumnsSheet> createState() => _ManageColumnsSheetState();
}

class _ManageColumnsSheetState extends State<ManageColumnsSheet> {
  final _newColumnController = TextEditingController();

  @override
  void dispose() {
    _newColumnController.dispose();
    super.dispose();
  }

  void _addColumn() {
    final name = _newColumnController.text.trim();
    if (name.isEmpty) return;
    context.read<BoardBloc>().add(BoardEvent.createColumnRequested(name: name));
    _newColumnController.clear();
    FocusScope.of(context).unfocus();
  }

  Future<void> _renameColumn(ColumnEntity column) async {
    final controller = TextEditingController(text: column.name);
    final newName = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rename column'),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 40,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (newName != null && newName.isNotEmpty && mounted) {
      context.read<BoardBloc>().add(
        BoardEvent.renameColumnRequested(columnId: column.id, name: newName),
      );
    }
  }

  Future<void> _deleteColumn(ColumnEntity column) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete "${column.name}"?'),
        content: Text(
          column.taskCount == 0
              ? 'This column will be removed.'
              : 'This will also permanently delete its ${column.taskCount} '
                  '${column.taskCount == 1 ? 'task' : 'tasks'}.',
        ),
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
        BoardEvent.deleteColumnRequested(columnId: column.id),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocBuilder<BoardBloc, BoardState>(
      builder: (context, state) {
        if (state is! BoardLoaded) return const SizedBox.shrink();
        final columns = state.board.sortedColumns;
        final canDeleteMore = columns.length > 1;

        return SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 20,
              bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Columns',
                  style: theme.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                Flexible(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: columns.length,
                    itemBuilder: (context, index) {
                      final column = columns[index];
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: _colorOf(column.colorHex),
                            shape: BoxShape.circle,
                          ),
                        ),
                        title: Text(column.name),
                        subtitle: Text(
                          '${column.taskCount} ${column.taskCount == 1 ? 'task' : 'tasks'}',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit_outlined, size: 20),
                              tooltip: 'Rename',
                              onPressed: () => _renameColumn(column),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, size: 20),
                              tooltip: canDeleteMore
                                  ? 'Delete'
                                  : 'A board needs at least one column',
                              onPressed: canDeleteMore
                                  ? () => _deleteColumn(column)
                                  : null,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const Divider(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _newColumnController,
                        decoration: const InputDecoration(
                          hintText: 'New column name',
                          isDense: true,
                          border: OutlineInputBorder(),
                        ),
                        onSubmitted: (_) => _addColumn(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.icon(
                      onPressed: state.actionInProgress ? null : _addColumn,
                      icon: const Icon(Icons.add, size: 18),
                      label: const Text('Add'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Color _colorOf(String hex) =>
      Color(int.parse('FF${hex.replaceFirst('#', '')}', radix: 16));
}
