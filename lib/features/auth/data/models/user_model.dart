import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kan_flow/features/auth/domain/entities/user_entity.dart';

class UserModel {
  final String id;
  final String email;
  final String name;
  final String? photoUrl;
  final String? fcmToken;
  final DateTime createdAt;
  final DateTime? lastSeenAt;
  final bool isEmailVerified;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    this.photoUrl,
    this.fcmToken,
    required this.createdAt,
    this.lastSeenAt,
    this.isEmailVerified = false,
  });

  // FIRESTORE READ
  /// Build from a Firestore document snapshot.
  /// The doc ID becomes the user id (we don't duplicate it in fields).
  factory UserModel.fromFireStore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();
    if (data == null) {
      throw const FormatException('User document data was null');
    }
    return UserModel(
      id: doc.id,
      email: (data['email'] ?? '') as String,
      name: (data['name'] ?? '') as String,
      photoUrl: data['photoUrl'] as String?,
      fcmToken: data['fcmToken'] as String?,
      createdAt: _toDate(data['createdAt']) ?? DateTime.now(),
      lastSeenAt: _toDate(data['lastSeenAt']),
      isEmailVerified: (data['isEmailVerified'] ?? false) as bool,
    );
  }

  //FIRESTORE WRITE
  /// Map for writing to Firestore. We DON'T write `id` (it's the doc ID).
  /// Dates are written as Firestore Timestamps for proper querying/sorting.
  Map<String, dynamic> toFirestore() {
    return {
      'email': email,
      'name': name,
      'photoUrl': photoUrl,
      'fcmToken': fcmToken,
      'createdAt': Timestamp.fromDate(createdAt),
      'lastSeenAt': lastSeenAt != null ? Timestamp.fromDate(lastSeenAt!) : null,
      'isEmailVerified': isEmailVerified,
    };
  }

  // Domain mapping
  UserEntity toUserEntity() => UserEntity(
    id: id,
    email: email,
    name: name,
    photoUrl: photoUrl,
    fcmToken: fcmToken,
    createdAt: createdAt,
    lastSeenAt: lastSeenAt,
    isEmailVerified: isEmailVerified,
  );

  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      id: entity.id,
      email: entity.email,
      name: entity.name,
      photoUrl: entity.photoUrl,
      fcmToken: entity.fcmToken,
      createdAt: entity.createdAt,
      lastSeenAt: entity.lastSeenAt,
      isEmailVerified: entity.isEmailVerified,
    );
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? name,
    String? photoUrl,
    String? fcmToken,
    DateTime? createdAt,
    DateTime? lastSeenAt,
    bool? isEmailVerified,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      photoUrl: photoUrl ?? this.photoUrl,
      fcmToken: fcmToken ?? this.fcmToken,
      createdAt: createdAt ?? this.createdAt,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
    );
  }


  /// Firestore may give us Timestamp, or (rarely) an ISO String. Handle both.
  static DateTime? _toDate(dynamic value) {
    if (value == null) return null;
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value is String) return DateTime.tryParse(value);
    return null;
  }
}
