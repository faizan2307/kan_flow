import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/project_entity.dart';

part 'projects_event.freezed.dart';

@freezed
sealed class ProjectsEvent with _$ProjectsEvent {
  const factory ProjectsEvent.started({required String userId}) =
      ProjectStarted;

  const factory ProjectsEvent.projectsUpdated(
    Either<Failure, List<ProjectEntity>> result,
  ) = ProjectsUpdated;

  /// User submitted the create-project sheet.
  const factory ProjectsEvent.createRequested({
    required String name,
    String? description,
    required String colorHex,
  }) = ProjectsCreateRequested;

  /// User confirmed deletion of a project.
  const factory ProjectsEvent.deleteRequested({
    required ProjectEntity project,
  }) = ProjectsDeleteRequested;

  /// User submitted the edit-project sheet.
  const factory ProjectsEvent.updateRequested({
    required ProjectEntity project,
    required String name,
    String? description,
    required String colorHex,
  }) = ProjectsUpdateRequested;

  /// Clear a shown action error (after the snackbar displays it).
  const factory ProjectsEvent.actionErrorCleared() = ProjectsActionErrorCleared;
}
