import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kan_flow/core/error/failures.dart';
import 'package:kan_flow/core/usecase/usecase.dart';
import 'package:kan_flow/features/auth/domain/entities/user_entity.dart';
import 'package:kan_flow/features/auth/domain/repositories/auth_repository.dart';
import 'package:kan_flow/features/auth/domain/value_objects/auth_value_objects.dart';

part 'sign_up_with_email.freezed.dart';

class SignUpWithEmailUseCase
    implements UseCase<UserEntity, SignUpWithEmailParams> {
  final AuthRepository authRepository;

  SignUpWithEmailUseCase({required this.authRepository});

  @override
  Future<Either<Failure, UserEntity>> call(SignUpWithEmailParams params) {
    return authRepository.signUpWithEmail(
      email: params.email,
      password: params.password,
      name: params.name,
    );
  }
}

@freezed
abstract class SignUpWithEmailParams with _$SignUpWithEmailParams {
  const factory SignUpWithEmailParams({
    required Email email,
    required Password password,
    required String name,
  }) = _SignUpWithEmailParams;
}
