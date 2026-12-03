import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../board/presentation/bloc/board_bloc.dart';
import '../../../../board/presentation/bloc/board_state.dart';
import '../../../domain/entities/project_entity.dart';
import 'package:kan_flow/features/board/presentation/bloc/board_event.dart';



/// Members sheet: live member list + add-by-email + remove.
///
/// It rebuilds from BoardBloc state, so when addMember succeeds and
/// watchProject re-emits, the new member row appears WITHOUT this sheet
/// doing anything — the stream reaches into the open bottom sheet.
class MembersSheet extends StatefulWidget {
  const MembersSheet({super.key});

  @override
  State<MembersSheet> createState() => _MembersSheetState();
}

class _MembersSheetState extends State<MembersSheet> {
  final _emailController = TextEditingController();
  ProjectRole _role = ProjectRole.member;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _addMember() {
    final email = _emailController.text.trim();
    if (email.isEmpty) return;
    context.read<BoardBloc>().add(
      BoardEvent.addMemberRequested(email: email, role: _role),
    );
    _emailController.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocBuilder<BoardBloc, BoardState>(
      builder: (context, state) {
        if (state is! BoardLoaded) return const SizedBox.shrink();

        final project = state.project;
        final me = context.read<BoardBloc>().currentUser;
        final canManage = project.canManageMembers(me.id);

        return Padding(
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
                'Members (${project.memberCount})',
                style: theme.textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 16),

              // ── Live member list ──
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: project.members.length,
                  itemBuilder: (context, index) {
                    final member = project.members[index];
                    final isOwner = member.userId == project.ownerId;
                    final isMe = member.userId == me.id;
                    // Remove allowed: admins remove others; anyone removes
                    // themself; the owner is permanent. (Domain re-checks.)
                    final canRemove =
                        !isOwner && (canManage || isMe);

                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        backgroundImage: member.photoUrl != null
                            ? NetworkImage(member.photoUrl!)
                            : null,
                        child: member.photoUrl == null
                            ? Text(member.initials)
                            : null,
                      ),
                      title: Text(
                        isMe ? '${member.name} (you)' : member.name,
                        style: theme.textTheme.bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(member.email,
                          style: theme.textTheme.bodySmall),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Chip(
                            label: Text(member.role.displayName),
                            visualDensity: VisualDensity.compact,
                            labelStyle: theme.textTheme.labelSmall,
                          ),
                          if (canRemove)
                            IconButton(
                              icon: const Icon(Icons.person_remove_outlined,
                                  size: 20),
                              tooltip: isMe ? 'Leave project' : 'Remove',
                              onPressed: () => context.read<BoardBloc>().add(
                                BoardEvent.removeMemberRequested(
                                    member: member),
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // ── Add member (owner/admin only) ──
              if (canManage) ...[
                const Divider(height: 32),
                Text('Add member',
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          hintText: 'their@email.com',
                          isDense: true,
                          border: OutlineInputBorder(),
                        ),
                        onSubmitted: (_) => _addMember(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    DropdownButton<ProjectRole>(
                      value: _role,
                      items: const [
                        DropdownMenuItem(
                            value: ProjectRole.member,
                            child: Text('Member')),
                        DropdownMenuItem(
                            value: ProjectRole.admin, child: Text('Admin')),
                        DropdownMenuItem(
                            value: ProjectRole.viewer,
                            child: Text('Viewer')),
                      ],
                      onChanged: (r) =>
                          setState(() => _role = r ?? ProjectRole.member),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                FilledButton.icon(
                  onPressed: state.actionInProgress ? null : _addMember,
                  icon: state.actionInProgress
                      ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                      : const Icon(Icons.person_add_alt, size: 18),
                  label: const Text('Add'),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}