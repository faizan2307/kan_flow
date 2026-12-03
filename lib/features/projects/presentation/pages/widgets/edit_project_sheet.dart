import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/project_entity.dart';
import '../../bloc/projects_bloc.dart';
import '../../bloc/projects_event.dart';
import '../../bloc/projects_state.dart';

/// Same shape as CreateProjectSheet, pre-filled with the project's current
/// values and dispatching an update instead of a create.
class EditProjectSheet extends StatefulWidget {
  final ProjectEntity project;

  const EditProjectSheet({super.key, required this.project});

  @override
  State<EditProjectSheet> createState() => _EditProjectSheetState();
}

class _EditProjectSheetState extends State<EditProjectSheet> {
  static const _colors = <String>[
    '#6366F1', // indigo
    '#0EA5E9', // sky
    '#10B981', // emerald
    '#F59E0B', // amber
    '#EF4444', // red
    '#8B5CF6', // violet
    '#EC4899', // pink
  ];

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late String _selectedColor;
  bool _submitted = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.project.name);
    _descriptionController =
        TextEditingController(text: widget.project.description ?? '');
    _selectedColor = _colors.contains(widget.project.colorHex)
        ? widget.project.colorHex
        : _colors.first;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _submitted = true);
      context.read<ProjectsBloc>().add(ProjectsEvent.updateRequested(
        project: widget.project,
        name: _nameController.text,
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        colorHex: _selectedColor,
      ));
    }
  }

  Color _toColor(String hex) =>
      Color(int.parse('FF${hex.replaceFirst('#', '')}', radix: 16));

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return BlocListener<ProjectsBloc, ProjectsState>(
      listenWhen: (prev, curr) =>
      _submitted &&
          prev is ProjectsLoaded &&
          curr is ProjectsLoaded &&
          prev.actionInProgress &&
          !curr.actionInProgress &&
          curr.actionError == null,
      listener: (context, state) => Navigator.of(context).pop(),
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + bottomInset),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Edit project',
                  style: theme.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 20),

              TextFormField(
                controller: _nameController,
                autofocus: true,
                textInputAction: TextInputAction.next,
                maxLength: 60,
                decoration: const InputDecoration(
                  labelText: 'Project name',
                  border: OutlineInputBorder(),
                  counterText: '',
                ),
                validator: (v) {
                  final t = (v ?? '').trim();
                  if (t.length < 2) return 'Name must be at least 2 characters';
                  if (t.length > 60) return 'Name must be at most 60 characters';
                  return null;
                },
              ),
              const SizedBox(height: 14),

              TextFormField(
                controller: _descriptionController,
                textInputAction: TextInputAction.done,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Description (optional)',
                  border: OutlineInputBorder(),
                ),
                onFieldSubmitted: (_) => _submit(),
              ),
              const SizedBox(height: 18),

              Text('Color', style: theme.textTheme.labelLarge),
              const SizedBox(height: 10),
              Wrap(
                spacing: 12,
                children: _colors.map((hex) {
                  final selected = hex == _selectedColor;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedColor = hex),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: _toColor(hex),
                        shape: BoxShape.circle,
                        border: selected
                            ? Border.all(
                            color: theme.colorScheme.onSurface, width: 3)
                            : null,
                      ),
                      child: selected
                          ? const Icon(Icons.check,
                          size: 18, color: Colors.white)
                          : null,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              BlocBuilder<ProjectsBloc, ProjectsState>(
                builder: (context, state) {
                  final inProgress =
                      state is ProjectsLoaded && state.actionInProgress;
                  return SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: inProgress ? null : _submit,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: inProgress
                          ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                          : const Text('Save changes'),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
