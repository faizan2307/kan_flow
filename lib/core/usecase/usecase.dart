import 'package:dartz/dartz.dart';
import 'package:kan_flow/core/error/failures.dart';



/// Base interface for all use cases
///
/// Use cases are business logic orchestrators that:
/// 1. Take input parameters (Params)
/// 2. Call repositories
/// 3. Return Either<Failure, Type> result
///
/// This pattern ensures:
/// - Consistent error handling across app
/// - Testability (easy to mock)
/// - Single responsibility
/// - Composability

abstract class UseCase<Type, Params> {
  /// Execute the use case
  ///
  /// Returns [Either] which is:
  /// - [Left] if operation fails: Either<Failure, T> returns Left(failure)
  /// - [Right] if operation succeeds: Either<Failure, T> returns Right(data)
  Future<Either<Failure, Type>> call(Params params);
}

/// Use [NoParams] when the use case needs NO input parameters
class NoParams {
  const NoParams();
}

/// Stream-based use case for real-time data (Firestore listeners)
///
/// Used when you need to return a stream instead of a Future
/// Example: GetBoardStream - continuously listens to Firestore changes
abstract class StreamUseCase<Type, Params> {
  /// Execute the use case and return a Stream
  ///
  /// Useful for Firestore real-time listeners, FCM streams, etc.
  Stream<Either<Failure, Type>> call(Params params);
}
