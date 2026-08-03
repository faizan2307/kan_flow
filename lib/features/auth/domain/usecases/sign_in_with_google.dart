import 'package:dartz/dartz.dart';
import 'package:kan_flow/core/error/failures.dart';
import 'package:kan_flow/core/usecase/usecase.dart';
import 'package:kan_flow/features/auth/domain/entities/user_entity.dart';
import 'package:kan_flow/features/auth/domain/repositories/auth_repository.dart';

/// Google OAuth sign-in. No params — the flow is driven by the OS/Google SDK.
class SignInWithGoogleUseCase implements UseCase<UserEntity, NoParams> {

  final AuthRepository authRepository;

  SignInWithGoogleUseCase({required this.authRepository});
  @override
  Future<Either<Failure, UserEntity>> call(NoParams params) => authRepository.signInWithGoogle();
}