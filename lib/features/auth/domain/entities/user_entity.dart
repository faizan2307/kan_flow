import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_entity.freezed.dart';

/// Pure domain representation of an authenticated user.
///
/// FREEZED gives us for free:
/// - Immutability (all fields final)
/// - copyWith
/// - Value equality (==, hashCode)
/// - toString
///
/// DESIGN NOTES:
/// - No Firebase types here (no `User`, no `DocumentSnapshot`).
/// - Fields are already-validated primitives. Validation happened at the
///   boundary (value objects) or the data came from a trusted source (Firebase).
/// - Business logic lives in the extension below, not in the UI.
@freezed
abstract class UserEntity with _$UserEntity {
  const UserEntity._(); // Private ctor enables custom getters/methods below.

  const factory UserEntity({
    required String id,
    required String email,
    required String name,
    String? photoUrl,
    String? fcmToken,
    required DateTime createdAt,
    DateTime? lastSeenAt,
    @Default(false) bool isEmailVerified,
  }) = _UserEntity;

  // ──────────────────────────────────────────────────────────────
  // DOMAIN BUSINESS LOGIC
  // ──────────────────────────────────────────────────────────────

  /// User has a complete profile (name + avatar set).
  bool get isProfileComplete =>
      name.trim().isNotEmpty && (photoUrl?.isNotEmpty ?? false);

  /// User can receive push notifications (FCM token registered).
  bool get canReceiveNotifications =>
      fcmToken != null && fcmToken!.isNotEmpty;

  /// User was active within the last 7 days.
  bool get isRecentlyActive {
    if (lastSeenAt == null) return false;
    return DateTime.now().difference(lastSeenAt!).inDays < 7;
  }

  /// Initials for avatar fallback (max 2 letters).
  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2 && parts[0].isNotEmpty && parts[1].isNotEmpty) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty
        ? name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase()
        : '?';
  }
}