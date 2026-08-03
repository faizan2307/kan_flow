import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kan_flow/features/projects/domain/entities/project_entity.dart';

part 'projects_state.freezed.dart';
@freezed
sealed class ProjectsState with _$ProjectsState {
  /// Bloc created, stream not yet emitting.
  const factory ProjectsState.loading() = ProjectsLoading;

  /// Live list. Re-emitted on EVERY Firestore snapshot.
  ///
  /// [actionInProgress] — a create/delete is in flight (show spinner on sheet)
  /// [actionError]      — last action failed (listener shows snackbar once)

  const factory ProjectsState.loaded({
    required List<ProjectEntity> projects,
    @Default(false) bool actionInProgress,
    String? actionError,
  }) = ProjectsLoaded;

  /// The STREAM itself failed (not an action) — e.g. permission denied.
  const factory ProjectsState.error(String message) = ProjectsError;
}
