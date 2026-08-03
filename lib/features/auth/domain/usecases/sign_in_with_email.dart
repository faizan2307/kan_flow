import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kan_flow/core/error/failures.dart';
import 'package:kan_flow/core/usecase/usecase.dart';
import 'package:kan_flow/features/auth/domain/entities/user_entity.dart';
import 'package:kan_flow/features/auth/domain/repositories/auth_repository.dart';
import 'package:kan_flow/features/auth/domain/value_objects/auth_value_objects.dart';

part 'sign_in_with_email.freezed.dart';

class SignInWithEmailUseCase
    implements UseCase<UserEntity, SignInWithEmailParams> {
  final AuthRepository authRepository;

  SignInWithEmailUseCase({required this.authRepository});

  @override
  Future<Either<Failure, UserEntity>> call(SignInWithEmailParams params) {
    return authRepository.signInWithEmail(
      email: params.email,
      pass: params.password,
    );
  }
}

@freezed
abstract class SignInWithEmailParams with _$SignInWithEmailParams {
  const factory SignInWithEmailParams({
    required Email email,
    required Password password,
  }) = _SignInWithEmailParams;
}
