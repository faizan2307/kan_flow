import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/error/exception.dart';
import '../../../auth/data/models/user_model.dart';
import '../models/project_model.dart';

abstract class ProjectRemoteDataSource {
  /// Real-time stream of projects where the user is a member.
  Stream<List<ProjectModel>> watchProjects({required String userId});

  Future<ProjectModel> getProject({required String projectId});

  Future<ProjectModel> createProject({
    required String name,
    String? description,
    required String colorHex,
    required String ownerId,
    required String ownerName,
    required String ownerEmail,
    String? ownerPhotoUrl,
  });

  Future<ProjectModel> updateProject({
    required String projectId,
    String? name,
    String? description,
    bool clearDescription = false,
    String? colorHex,
  });

  Future<void> deleteProject({required String projectId});

  Future<UserModel?> findUserByEmail({required String email});

  Future<ProjectModel> addMember({
    required String projectId,
    required ProjectMemberModel member,
  });

  Future<ProjectModel> removeMember({
    required String projectId,
    required String memberUserId,
  });

  Stream<ProjectModel> watchProject({required String projectId});
}

class ProjectRemoteDataSourceImpl implements ProjectRemoteDataSource {
  final FirebaseFirestore _firestore;

  ProjectRemoteDataSourceImpl({required this._firestore});

  CollectionReference<Map<String, dynamic>> get _projects =>
      _firestore.collection('projects');

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  // ──────────────────────────────────────────────────────────────
  // THE REAL-TIME QUERY — the heart of this feature
  // ──────────────────────────────────────────────────────────────

  /// arrayContains: "documents whose memberIds array contains this uid".
  /// orderBy updatedAt desc: most recently active projects first.
  ///
  /// .snapshots() returns a Stream<QuerySnapshot> that fires:
  ///   - immediately with current results on first listen
  ///   - again on EVERY change to ANY matching doc (create/update/delete),
  ///     including changes made by other users on other devices
  ///
  /// NOTE: this compound query (arrayContains + orderBy on another field)
  /// requires a COMPOSITE INDEX. The first run throws failed-precondition
  /// with a console link that creates the index in one click. That is
  /// normal and expected — see the guide.

  @override
  Stream<List<ProjectModel>> watchProjects({required String userId}) {
    return _projects
        .where("memberIds", arrayContains: userId)
        .orderBy("updatedAt", descending: true)
        .snapshots()
        .map((snapshot) {
          try {
            return snapshot.docs.map(ProjectModel.fromFirestore).toList();
          } on FormatException catch (e) {
            throw SerializationException(message: e.message);
          }
        });
  }

  @override
  Future<ProjectModel> getProject({required String projectId}) async {
    try {
      final doc = await _projects.doc(projectId).get();
      if (!doc.exists) {
        throw FirebaseFirestoreException(
          message: 'Project not found',
          code: 'not-found',
        );
      }
      return ProjectModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to load project',
        code: e.code,
      );
    } on FormatException catch (e) {
      throw SerializationException(message: e.message);
    }
  }

  // ──────────────────────────────────────────────────────────────
  // CREATE
  // ──────────────────────────────────────────────────────────────

  @override
  Future<ProjectModel> createProject({
    required String name,
    String? description,
    required String colorHex,
    required String ownerId,
    required String ownerName,
    required String ownerEmail,
    String? ownerPhotoUrl,
  }) async {
    try {
      final ownerAsMember = ProjectMemberModel(
        userId: ownerId,
        name: ownerName,
        email: ownerEmail,
        photoUrl: ownerPhotoUrl,
        role: 'owner',
        joinedAt: DateTime.now(),
      );
      // // .add() generates the document id for us.
      //
      //
      // final docRef = await _projects.add(
      //   ProjectModel.createMap(
      //     name: name,
      //     description: description,
      //     colorHex: colorHex,
      //     ownerId: ownerId,
      //     ownerAsMember: ownerAsMember,
      //   ),
      // );
      //
      // // Read it back so the returned model carries the SERVER timestamps
      // // and the generated id.
      // final doc = await docRef.get();

      final batch = _firestore.batch();

      // 1) The project doc — doc() with no args generates the id locally,
      //    so we can reference subcollections BEFORE committing.
      final projectRef = _projects.doc();
      batch.set(
        projectRef,
        ProjectModel.createMap(
          name: name,
          description: description,
          colorHex: colorHex,
          ownerId: ownerId,
          ownerAsMember: ownerAsMember,
        ),
      );

      // 2) Default columns in the same atomic commit.
      const defaults = [
        ('To Do', 1.0, '#94A3B8'),
        ('In Progress', 2.0, '#F59E0B'),
        ('Done', 3.0, '#10B981'),
      ];
      for (final (colName, order, color) in defaults) {
        batch.set(projectRef.collection('columns').doc(), {
          'name': colName,
          'orderIndex': order,
          'colorHex': color,
          'taskLimit': null,
        });
      }

      await batch.commit(); // project + 3 columns: all or nothing

      final doc = await projectRef.get();
      return ProjectModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to create project',
        code: e.code,
      );
    }
  }

  // ──────────────────────────────────────────────────────────────
  // DELETE
  // ──────────────────────────────────────────────────────────────

  @override
  Future<void> deleteProject({required String projectId}) async {
    try {
      await _projects.doc(projectId).delete();
      // NOTE: this deletes ONLY the project doc. Subcollections (columns,
      // tasks — coming in the Board feature) are NOT auto-deleted by
      // Firestore. We'll handle cascade deletion when the Board exists,
      // either client-side batch or a Cloud Function.
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to delete project',
        code: e.code,
      );
    }
  }

  @override
  Future<ProjectModel> updateProject({
    required String projectId,
    String? name,
    String? description,
    bool clearDescription = false,
    String? colorHex,
  }) async {
    try {
      final updates = <String, dynamic>{
        if (name != null) 'name': name,
        if (clearDescription)
          'description': FieldValue.delete()
        else if (description != null)
          'description': description,
        if (colorHex != null) 'colorHex': colorHex,
        'updatedAt': FieldValue.serverTimestamp(),
      };

      await _projects.doc(projectId).update(updates);

      final doc = await _projects.doc(projectId).get();
      return ProjectModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to update project',
        code: e.code,
      );
    }
  }

  // ──────────────────────────────────────────────────────────────
  // EMAIL LOOKUP — single-field where, auto-indexed, no composite needed
  // ──────────────────────────────────────────────────────────────

  @override
  Future<UserModel?> findUserByEmail({required String email}) async {
    try {
      final snapshot = await _users
          .where('email', isEqualTo: email)
          .limit(1)
          .get();
      if (snapshot.docs.isEmpty) return null;
      return UserModel.fromFireStore(snapshot.docs.first);
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to look up user',
        code: e.code,
      );
    }
  }

  // ──────────────────────────────────────────────────────────────
  // ADD MEMBER — FieldValue.arrayUnion: atomic, concurrency-safe
  // ──────────────────────────────────────────────────────────────

  /// arrayUnion appends server-side WITHOUT reading first:
  /// - atomic: both denormalized fields change in one write
  /// - concurrency-safe: two admins adding different members at the same
  ///   moment both succeed — the server merges the arrays; no lost update
  /// - idempotent: unioning an element that's already present is a no-op
  ///   (the domain's duplicate check makes this a belt-and-suspenders)
  @override
  Future<ProjectModel> addMember({
    required String projectId,
    required ProjectMemberModel member,
  }) async {
    try {
      final ref = _projects.doc(projectId);
      await ref.update({
        'memberIds': FieldValue.arrayUnion([member.userId]),
        'members': FieldValue.arrayUnion([member.toMap()]),
        'updatedAt': FieldValue.serverTimestamp(),
      });
      final doc = await ref.get();
      return ProjectModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to add member',
        code: e.code,
      );
    }
  }

  // ──────────────────────────────────────────────────────────────
  // REMOVE MEMBER — a TRANSACTION, not arrayRemove. Here's why:
  // ──────────────────────────────────────────────────────────────

  /// arrayRemove on an array of MAPS requires the removal value to match
  /// the stored map EXACTLY — every field, including the Timestamp in
  /// joinedAt, byte-for-byte. Rebuilding that map client-side is fragile
  /// (a null-vs-absent field or timestamp precision mismatch silently
  /// removes nothing).
  ///
  /// A transaction is the robust alternative: READ the doc, filter the
  /// members array by userId in Dart, WRITE both fields back. Firestore
  /// guarantees the doc hasn't changed between our read and write — if it
  /// has (another admin edited members concurrently), the transaction
  /// automatically RETRIES with fresh data. Read-modify-write, made safe.
  ///
  /// Transaction vs batch, in one line: batch = blind writes, atomic;
  /// transaction = writes that DEPEND ON a read, atomic AND
  /// conflict-retried.
  @override
  Future<ProjectModel> removeMember({
    required String projectId,
    required String memberUserId,
  }) async {
    try {
      final ref = _projects.doc(projectId);

      await _firestore.runTransaction((transaction) async {
        final snapshot = await transaction.get(ref);
        final data = snapshot.data();
        if (data == null) {
          throw FirebaseFirestoreException(
            message: 'Project not found',
            code: 'not-found',
          );
        }

        final memberIds = List<String>.from(data['memberIds'] ?? const [])
          ..remove(memberUserId);

        final members = ((data['members'] ?? const []) as List)
            .where((m) => (m as Map)['userId'] != memberUserId)
            .toList();

        transaction.update(ref, {
          'memberIds': memberIds,
          'members': members,
          'updatedAt': FieldValue.serverTimestamp(),
        });
      });

      final doc = await ref.get();
      return ProjectModel.fromFirestore(doc);
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to remove member',
        code: e.code,
      );
    }
  }

  // impl — doc().snapshots() is the single-document sibling of the
  // collection listener you've used everywhere:
  @override
  Stream<ProjectModel> watchProject({required String projectId}) {
    return _projects.doc(projectId).snapshots().map((doc) {
      if (!doc.exists) {
        throw FirebaseFirestoreException(
          message: 'Project not found',
          code: 'not-found',
        );
      }
      return ProjectModel.fromFirestore(doc);
    });
  }
}
