import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kan_flow/core/error/failures.dart';
import 'package:kan_flow/core/usecase/usecase.dart';
import 'package:kan_flow/features/auth/domain/repositories/auth_repository.dart';

part 'update_fcm_token.freezed.dart';

class UpdateFcmTokenUseCase implements UseCase<Unit, UpdateFCMParams> {
  final AuthRepository authRepository;

  UpdateFcmTokenUseCase({required this.authRepository});

  @override
  Future<Either<Failure, Unit>> call(UpdateFCMParams params) =>
      authRepository.updateFcmToken(userId: params.userId, token: params.token);
}

@freezed
abstract class UpdateFCMParams with _$UpdateFCMParams {
  const factory UpdateFCMParams({
    required String userId,
    required String token,
  }) = _UpdateFCMParams;
}
