import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:kan_flow/core/error/failures.dart';
import 'package:kan_flow/core/network/network_info.dart';
import 'package:kan_flow/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:kan_flow/features/auth/domain/entities/user_entity.dart';
import 'package:kan_flow/features/auth/domain/repositories/auth_repository.dart';
import 'package:kan_flow/features/auth/domain/value_objects/auth_value_objects.dart';

import '../../../../core/error/exception.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;
  final NetworkInfo networkInfo;

  AuthRepositoryImpl({
    required this.authRemoteDataSource,
    required this.networkInfo,
  });

  // ──────────────────────────────────────────────────────────────
  // AUTH STATE STREAM
  // ──────────────────────────────────────────────────────────────

  @override
  Stream<Either<Failure, UserEntity?>>
  get authStateChanges => authRemoteDataSource.userStream.transform(
    StreamTransformer<UserModel?, Either<Failure, UserEntity?>>.fromHandlers(
      handleData: (model, sink) {
        sink.add(Right(model?.toUserEntity()));
      },
      handleError: (error, stackTrace, sink) {
        // A thrown error inside the stream becomes a Left emission,
        // so the stream stays alive instead of breaking.
        sink.add(Left(_mapToFailure(error)));
      },
    ),
  );

  @override
  Future<Either<Failure, UserEntity?>> getCurrentUser() async {
    try {
      final model = await authRemoteDataSource.getCurrentUser();
      return Right(model?.toUserEntity());
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithEmail({
    required Email email,
    required Password pass,
  }) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }
    try {
      final model = await authRemoteDataSource.signInWithEmail(
        email: email.value,
        password: pass.value,
      );
      return Right(model.toUserEntity());
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> sendPasswordResetEmail({
    required Email email,
  }) async {
    if (!await networkInfo.isConnected) {
      return Left(NetworkFailure());
    }
    try {
      await authRemoteDataSource.sendPasswordResetEmail(email: email.value);
      return const Right(unit);
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithGoogle() async {
    if (!await networkInfo.isConnected) {
      return Left(NetworkFailure());
    }
    try {
      final model = await authRemoteDataSource.signInWithGoogle();
      return Right(model.toUserEntity());
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> signOut() async {
    if (!await networkInfo.isConnected) {
      return Left(NetworkFailure());
    }
    try {
      await authRemoteDataSource.signOut();
      return const Right(unit);
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signUpWithEmail({
    required Email email,
    required Password password,
    required String name,
  }) async {
    if (!await networkInfo.isConnected) {
      return Left(NetworkFailure());
    }
    try {
      final model = await authRemoteDataSource.signUpWithEmail(
        email: email.value,
        password: password.value,
        name: name,
      );
      return Right(model.toUserEntity());
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateFcmToken({
    required String userId,
    required String token,
  }) async {
    if (!await networkInfo.isConnected) {
      return Left(NetworkFailure());
    }
    try {
      await authRemoteDataSource.updateFcmToken(userId: userId, token: token);
      return const Right(unit);
    } catch (e) {
      return Left(_mapToFailure(e));
    }
  }

  Failure _mapToFailure(Object error) {
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'user-not-found':
          return const UserNotFoundFailure();
        case 'wrong-password':
        case 'invalid-credential':
          return const WrongPasswordFailure();
        case 'user-disabled':
          return const UserDisabledFailure();
        case 'email-already-in-use':
          return const EmailAlreadyExists();
        case 'weak-password':
          return const WeakPassword();
        case 'cancelled':
          return const AuthenticationFailure(message: 'Sign-in was cancelled.');
        case 'network-request-failed':
          return const NetworkFailure();
        case 'too-many-requests':
          return const AuthenticationFailure(
            message: 'Too many attempts. Please try again later.',
          );
        default:
          return AuthenticationFailure(message: error.message ?? "");
      }
    }

    if (error is FirebaseFirestoreException) {
      if (error.code == 'permission-denied') {
        return const PermissionDeniedFailure();
      }
      if (error.code == 'not-found') {
        return const NotFoundFailure();
      }
      return DataFailure(message: error.message);
    }

    if (error is NetworkException) {
      return const NetworkFailure();
    }

    if (error is SerializationException) {
      return InvalidDataFailure(message: error.message);
    }

    if (error is CacheException) {
      return CacheFailure(message: error.message);
    }

    return UnknownFailure(originalError: error);
  }
}
