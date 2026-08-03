import 'package:equatable/equatable.dart';

/// Value objects guard the boundary: invalid input can't construct a valid object.
///
/// We expose TWO things on each:
/// 1. A throwing factory — used INSIDE the app once input is trusted
/// 2. A static `validate()` returning an error String? — used by the UI form
///    BEFORE construction, so we never construct an invalid object.

// EMAIL
class Email extends Equatable {
  final String value;

  const Email._(this.value);

  @override
  List<Object?> get props => [value];

  /// Throws [ArgumentError] if invalid. Call only after validate() passes,
  /// or when the value is already known-good (e.g. from Firebase).
  factory Email(String input) {
    final normalised = input.trim().toLowerCase();
    final error = validate(normalised);

    if (error != null) throw ArgumentError(error);
    return Email._(normalised);
  }

  /// Returns null if valid, else a user-facing error message.
  /// Use this in TextFormField validators.
  static String? validate(String? input) {
    final v = input?.trim() ?? "";
    if (v.isEmpty) return 'Email is required';
    final regex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (!regex.hasMatch(v)) return 'Enter a valid email address';
    return null;
  }

  @override
  String toString() => value;
}

// PASSWORD

class Password extends Equatable {
  static const int minLength = 8;

  final String value;

  const Password._(this.value);

  factory Password(String input) {
    final error = validate(input);
    if (error != null) throw ArgumentError(error);
    return Password._(input);
  }

  /// Production-grade rule: 8+ chars, at least one letter and one number.
  /// Tune to your security requirements.
  static String? validate(String? input) {
    if(input == null) return null;
    if (input.isEmpty) return 'Password is required';
    if (input.length < minLength) {
      return 'Password must be at least $minLength characters';
    }
    if (!RegExp(r'[A-Za-z]').hasMatch(input)) {
      return 'Password must contain a letter';
    }
    if (!RegExp(r'[0-9]').hasMatch(input)) {
      return 'Password must contain a number';
    }
    return null;
  }

  @override
  List<Object?> get props => [value];

  // Never print the actual password in logs
  @override
  String toString() => 'Password(••••••••)';
}
