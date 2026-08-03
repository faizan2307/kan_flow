/// Thrown when Firebase Auth operations fail
/// Examples: user not found, wrong password, email already exists
class FireBaseAuthException implements Exception {
  final String message;
  final String? code;

  FireBaseAuthException({required this.message, this.code});

  @override
  String toString() => 'FirebaseAuthException : [$code] $message';
}

/// Thrown when Firestore operations fail
/// Examples: permission denied, document not found, query error
class FirebaseFirestoreException implements Exception {
  final String message;
  final String?
  code; // Firestore error code: 'permission-denied', 'not-found', etc.

  FirebaseFirestoreException({required this.message, this.code});

  @override
  String toString() => 'FirebaseFirestoreException: [$code] $message';
}

/// Thrown when FCM (Firebase Cloud Messaging) operations fail
class FirebaseMessagingException implements Exception {
  final String message;

  FirebaseMessagingException({required this.message});

  @override
  String toString() => 'FirebaseMessagingException: $message';
}

/// Thrown when network is unavailable (no internet connection)
class NetworkException implements Exception {
  final String message;

  NetworkException({required this.message});

  @override
  String toString() => 'NetworkException: $message';
}

/// Thrown when a network request times out
class TimeoutException implements Exception {
  final String message;

  TimeoutException({required this.message});

  @override
  String toString() => 'TimeoutException: $message';
}

/// Thrown when JSON parsing fails (malformed JSON, missing fields, type mismatches)
class SerializationException implements Exception {
  final String message;
  final dynamic originalData;

  SerializationException({required this.message, this.originalData});

  @override
  String toString() => 'SerializationException: $message';
}

/// Thrown when local cache (Hive) operations fail
class CacheException implements Exception {
  final String message;

  CacheException({required this.message});

  @override
  String toString() => 'CacheException: $message';
}

/// Unknown exception that doesn't fit other categories
class UnknownException implements Exception {
  final String message;
  final dynamic originalError;

  UnknownException({required this.message, this.originalError});

  @override
  String toString() => 'UnknownException: $message';
}
