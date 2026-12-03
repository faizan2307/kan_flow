import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/auth_repository.dart';
import '../value_objects/auth_value_objects.dart';

part 'send_password_reset_email.freezed.dart';

class SendPasswordResetEmailUseCase
    implements UseCase<Unit, SendPasswordResetEmailParams> {
  final AuthRepository authRepository;

  const SendPasswordResetEmailUseCase({required this.authRepository});

  @override
  Future<Either<Failure, Unit>> call(
    SendPasswordResetEmailParams params,
  ) {
    return authRepository.sendPasswordResetEmail(email: params.email);
  }
}

@freezed
abstract class SendPasswordResetEmailParams
    with _$SendPasswordResetEmailParams {
  const factory SendPasswordResetEmailParams({required Email email}) =
      _SendPasswordResetEmailParams;
}
