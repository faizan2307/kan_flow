import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

part 'watch_project.freezed.dart';

class WatchProjectUseCase
    implements StreamUseCase<ProjectEntity, WatchProjectParams> {
  final ProjectRepository repository;

  const WatchProjectUseCase({required this.repository});

  @override
  Stream<Either<Failure, ProjectEntity>> call(WatchProjectParams params) {
    return repository.watchProject(projectId: params.projectId);
  }
}

@freezed
abstract class WatchProjectParams with _$WatchProjectParams {
  const factory WatchProjectParams({required String projectId}) =
  _WatchProjectParams;
}