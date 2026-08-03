import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure({required this.message});

  @override
  List<Object?> get props => [message];
}

///Authentication Failures

// User tried to sign in with credentials that don't exist
class UserNotFoundFailure extends Failure {
  const UserNotFoundFailure({
    super.message = 'User not found. Please check your email.',
  });
}

// User provided a weak password (< 6 characters, no uppercase, etc.)
class WeakPassword extends Failure {
  const WeakPassword({
    super.message =
        'Password is too weak. Use 8+ characters with uppercase, lowercase, and numbers.',
  });
}

// Email already has an account
class EmailAlreadyExists extends Failure {
  const EmailAlreadyExists({
    super.message = "This email is already registered.",
  });
}

// User provided wrong password
class WrongPasswordFailure extends Failure {
  const WrongPasswordFailure({
    super.message = 'Password is incorrect.',
  });
}

// User's account is disabled
class UserDisabledFailure extends Failure {
  const UserDisabledFailure({
    super.message = 'This account has been disabled.',
  });
}

// Generic authentication failure
class AuthenticationFailure extends Failure {
  const AuthenticationFailure({
    super.message = 'Authentication failed. Please try again.',
  });
}

/// Authorisation failures
// User doesn't have permission to perform this action
class PermissionDeniedFailure extends Failure {
  const PermissionDeniedFailure({
    super.message = 'You don\'t have permission to perform this action.',
  });
}

// User doesn't have access to this resource
class AccessDeniedFailure extends Failure {
  const AccessDeniedFailure({
    super.message = 'Access denied.',
  });
}


/// DATA FAILURES
// Requested resource not found (document, project, task, etc.)
class NotFoundFailure extends Failure {
  const NotFoundFailure({
    super.message = 'Resource not found.',
  });
}

// Invalid data format (JSON parsing error, type mismatch, missing field)
class InvalidDataFailure extends Failure {
  final dynamic originalData;

  const InvalidDataFailure({
    super.message = 'Invalid data received from server.',
    this.originalData,
  });

  @override
  List<Object?> get props => [message, originalData];
}

// Duplicate resource already exists
class DuplicateFailure extends Failure {
  const DuplicateFailure({
    super.message = 'This resource already exists.',
  });
}

// Generic data failure
class DataFailure extends Failure {
  const DataFailure({
    super.message = 'Data operation failed. Please try again.',
  });
}


/// NETWORK FAILURES
// No internet connection
class NetworkFailure extends Failure {
  const NetworkFailure({
    super.message = 'No internet connection. Please check your network.',
  });
}

// Network request timed out
class TimeoutFailure extends Failure {
  const TimeoutFailure({
    super.message = 'Request timed out. Please try again.',
  });
}

// Server returned an error (5xx)
class ServerFailure extends Failure {
  final int? statusCode;

  const ServerFailure({
    super.message = 'Server error. Please try again later.',
    this.statusCode,
  });

  @override
  List<Object?> get props => [message, statusCode];
}


/// CACHE FAILURES
// Local cache is empty or expired
class CacheFailure extends Failure {
  const CacheFailure({
    super.message = 'Local cache is empty. Please sync with server.',
  });
}

/// UNKNOWN FAILURES
// Unexpected error that doesn't fit other categories
class UnknownFailure extends Failure {
  final dynamic originalError;

  const UnknownFailure({
    super.message = 'An unexpected error occurred.',
    this.originalError,
  });

  @override
  List<Object?> get props => [message, originalError];
}
