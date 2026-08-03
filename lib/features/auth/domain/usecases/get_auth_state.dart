import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

/// Streams the current auth state for the whole app.
///
/// This is the reactive backbone:
///   AuthBloc subscribes once on startup → emits Authenticated/Unauthenticated
///   → go_router redirects accordingly.
///
/// Emits:
/// - Right(UserEntity) signed in
/// - Right(null)       signed out
/// - Left(Failure)     profile resolution failed
class GetAuthState implements StreamUseCase<UserEntity?, NoParams> {
  final AuthRepository repository;

  const GetAuthState(this.repository);

  @override
  Stream<Either<Failure, UserEntity?>> call(NoParams params) {
    return repository.authStateChanges;
  }
}