
import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/project_entity.dart';
import '../repositories/project_repository.dart';

part 'watch_projects.freezed.dart';

class WatchProjectsUseCase
    implements StreamUseCase<List<ProjectEntity>, WatchProjectUseCaseParams> {
  final ProjectRepository repository;

  WatchProjectsUseCase({required this.repository});

  @override
  Stream<Either<Failure, List<ProjectEntity>>> call(
    WatchProjectUseCaseParams params,
  ) => repository.watchProjects(userId: params.userId);
}

@freezed
abstract class WatchProjectUseCaseParams with _$WatchProjectUseCaseParams {
  const factory WatchProjectUseCaseParams({required String userId}) =
      _WatchProjectUseCaseParams;
}
