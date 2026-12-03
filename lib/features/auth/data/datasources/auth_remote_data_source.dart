import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:kan_flow/features/auth/data/models/user_model.dart';

import '../../../../core/error/exception.dart';

/// Data source contract. Throws typed exceptions from core/error/exceptions.dart.
/// It NEVER returns Either — converting exceptions to failures is the
/// repository's responsibility.

abstract class AuthRemoteDataSource {
  /// Emits the Firestore-backed UserModel on sign-in, null on sign-out.
  Stream<UserModel?> get userStream;

  Future<UserModel?> getCurrentUser();

  Future<UserModel> signInWithEmail({
    required String email,
    required String password,
  });

  Future<UserModel> signUpWithEmail({
    required String email,
    required String password,
    required String name,
  });

  Future<UserModel> signInWithGoogle();

  Future<void> signOut();

  Future<void> sendPasswordResetEmail({required String email});

  Future<void> updateFcmToken({required String userId, required String token});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final fb.FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  // final GoogleSignIn _googleSignIn;

  AuthRemoteDataSourceImpl({
    required this._auth,
    required this._firestore,
    // required this._googleSignIn,
  });

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  // ──────────────────────────────────────────────────────────────
  // AUTH STATE STREAM
  // ──────────────────────────────────────────────────────────────

  /// FirebaseAuth tells us WHO is logged in (uid). We then read the Firestore
  /// profile doc to build a full UserModel (name, photo, fcmToken, etc.).
  ///
  /// asyncMap lets us do the Firestore read per auth event while keeping the
  /// stream contract intact.

  @override
  Stream<UserModel?> get userStream =>
      _auth.authStateChanges().asyncMap((fbUser) {
        if (fbUser == null) return null;
        return _resolveProfile(fbUser);
      });

  @override
  Future<UserModel?> getCurrentUser() async {
    final fbUser = _auth.currentUser;
    if (fbUser == null) return null;
    return _resolveProfile(fbUser);
  }

  Future<UserModel> _resolveProfile(fb.User fbUser) async {
    try {
      final doc = await _users.doc(fbUser.uid).get();
      if (doc.exists) {
        return UserModel.fromFireStore(doc);
      }
      // Profile doc missing -> bootstrap it.
      final model = UserModel(
        id: fbUser.uid,
        email: fbUser.email ?? '',
        name: fbUser.displayName ?? (fbUser.email?.split('@').first ?? 'User'),
        photoUrl: fbUser.photoURL,
        createdAt: DateTime.now(),
        isEmailVerified: fbUser.emailVerified,
      );
      await _users.doc(fbUser.uid).set(model.toFirestore());
      return model;
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to read user profile',
        code: e.code,
      );
    } on FormatException catch (e) {
      throw SerializationException(message: e.message);
    }
  }

  // EMAIL SIGN IN

  @override
  Future<UserModel> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final cred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return await _resolveProfile(cred.user!);
    } on fb.FirebaseAuthException catch (e) {
      throw FirebaseAuthException(
        message: e.message ?? 'Sign in failed',
        code: e.code, // 'user-not-found', 'wrong-password', 'user-disabled'...
      );
    } on FirebaseFirestoreException {
      rethrow; // already a precise, mapped exception from _resolveProfile
    } on SerializationException {
      rethrow;
    } catch (e) {
      throw UnknownException(message: 'Sign in failed', originalError: e);
    }
  }

  @override
  Future<UserModel> signUpWithEmail({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final fbUser = cred.user!;
      // Set the Firebase display name (used by some Firebase features).

      await fbUser.updateDisplayName(name);
      // Create our Firestore profile doc — the source of truth for the app.

      final model = UserModel(
        id: fbUser.uid,
        email: email,
        name: name,
        photoUrl: fbUser.photoURL,
        createdAt: DateTime.now(),
        isEmailVerified: fbUser.emailVerified,
      );
      await _users.doc(fbUser.uid).set(model.toFirestore());
      return model;
    } on fb.FirebaseAuthException catch (e) {
      throw FirebaseAuthException(
        message: e.message ?? 'Sign up failed',
        code: e.code, // 'email-already-in-use', 'weak-password'...
      );
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to create profile',
        code: e.code,
      );
    } catch (e) {
      throw UnknownException(message: 'Sign up failed', originalError: e);
    }
  }

  // Password reset
  @override
  Future<void> sendPasswordResetEmail({required String email}) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on fb.FirebaseAuthException catch (e) {
      throw FirebaseAuthException(
        message: e.message ?? 'Failed to send reset email',
        code: e.code, // 'user-not-found'...
      );
    } catch (e) {
      throw UnknownException(
        message: 'Failed to send reset email',
        originalError: e,
      );
    }
  }

  @override
  Future<UserModel> signInWithGoogle() async {
    try {
      // v7: platform must support the interactive authenticate() flow.
      if (!GoogleSignIn.instance.supportsAuthenticate()) {
        throw FirebaseAuthException(
          message: 'Google sign-in is not supported on this platform.',
          code: 'unsupported',
        );
      }
      // v7: authenticate() replaces v6's signIn().
      // Throws GoogleSignInException (code == canceled) if the user backs out.
      final googleUser = await GoogleSignIn.instance.authenticate();
      // v7: authentication only carries the idToken (auth vs authorization split).
      // Firebase only needs the idToken, so this is sufficient.
      final idToken = googleUser.authentication.idToken;
      if (idToken == null) {
        throw FirebaseAuthException(
          message: 'Google did not return an ID token.',
          code: 'missing-id-token',
        );
      }

      final credential = fb.GoogleAuthProvider.credential(idToken: idToken);
      final cred = await _auth.signInWithCredential(credential);

      // Bootstraps the Firestore profile doc on first sign-in.
      return await _resolveProfile(cred.user!);
    } on GoogleSignInException catch (e) {
      // User cancellation or platform error from the Google SDK.
      throw FirebaseAuthException(
        message: 'Google sign-in was cancelled or failed.',
        code: e.code == GoogleSignInExceptionCode.canceled
            ? 'cancelled'
            : 'google-error',
      );
    } on fb.FirebaseAuthException catch (e) {
      throw FirebaseAuthException(
        message: e.message ?? 'Google sign-in failed',
        code: e.code, // 'account-exists-with-different-credential'...
      );
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to read profile',
        code: e.code,
      );
    } on FirebaseFirestoreException {
      rethrow; // already a precise, mapped exception from _resolveProfile
    } on SerializationException {
      rethrow;
    } catch (e) {
      throw UnknownException(
        message: 'Google sign-in failed',
        originalError: e,
      );
    }
  }

  // ──────────────────────────────────────────────────────────────
  // SIGN OUT
  // ──────────────────────────────────────────────────────────────

  @override
  Future<void> signOut() async {
    // Clear the FCM token BEFORE signing out of Firebase Auth: the security
    // rules only let a user write their own /users/{uid} doc, so this must
    // happen while `_auth.currentUser` is still this user. Best-effort —
    // losing this write just means one stale token lingers until the next
    // login's upload overwrites it; it must never block sign-out.
    final uid = _auth.currentUser?.uid;
    if (uid != null) {
      try {
        await _users.doc(uid).update({'fcmToken': FieldValue.delete()});
      } catch (e) {
        debugPrint('Failed to clear FCM token on sign out (ignored): $e');
      }
    }

    try {
      // Sign out of Google too, so the account chooser shows next time.
      await Future.wait([_auth.signOut(), GoogleSignIn.instance.signOut()]);
    } catch (e) {
      throw UnknownException(message: 'Sign out failed', originalError: e);
    }
  }

  // FCM TOKEN
  @override
  Future<void> updateFcmToken({
    required String userId,
    required String token,
  }) async {
    try {
      await _users.doc(userId).update({'fcmToken': token});
    } on FirebaseException catch (e) {
      throw FirebaseFirestoreException(
        message: e.message ?? 'Failed to update FCM token',
        code: e.code,
      );
    } catch (e) {
      throw UnknownException(
        message: 'Failed to update FCM token',
        originalError: e,
      );
    }
  }
}
