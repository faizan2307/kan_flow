import 'dart:async';

import 'package:flutter/material.dart';
import 'package:kan_flow/core/notifications/notification_service.dart';
import 'package:kan_flow/features/auth/domain/usecases/update_fcm_token.dart';
import 'package:kan_flow/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:kan_flow/features/auth/presentation/bloc/auth_state.dart';

/// Keeps /users/{uid}.fcmToken current. A small COORDINATOR — deliberately
/// not inside AuthBloc (auth shouldn't know notifications exist) and not
/// inside NotificationService (which shouldn't know about auth). It watches
/// both and connects them:
///
///   AuthBloc emits Authenticated ──┐
///                                  ├──> UpdateFcmTokenUseCase(uid, token)
///   FCM rotates the token ─────────┘
///
/// Upload triggers:
///   1. user logs in / session restores  -> upload current token
///   2. FCM rotates the token           -> re-upload for the signed-in user

class FcmTokenRegistrar {
  final AuthBloc _authBloc;
  final NotificationService _notificationService;
  final UpdateFcmTokenUseCase _updateFcmTokenUseCase;

  StreamSubscription? _authSub;
  StreamSubscription<String>? _tokenSub;
  String? _currentUserId;

  FcmTokenRegistrar({
    required this._authBloc,
    required this._notificationService,
    required this._updateFcmTokenUseCase,
  });

  // Call once in main(), after the AuthBloc exists.
  void start() {
    // Trigger 1: auth transitions.
    _authSub = _authBloc.stream.listen((state) {
      if (state is Authenticated) {
        // Only on a CHANGE of user (login / user switch), not on every
        // Authenticated re-emission.
        if (_currentUserId != state.entity.id) {
          _currentUserId = state.entity.id;
          _uploadCurrentToken();
        }
      } else if (state is UnAuthenticated) {
        _currentUserId = null;
        // NOTE: we deliberately do NOT delete the Firestore token on
        // logout here — the repository's signOut is the better place if
        // you want "no notifications after logout" (clear the field there).
        // Leaving it also means missing that write offline isn't fatal.
      }
    });

    // Trigger 2: token rotation while someone is signed in.
    _notificationService.onTokenRefresh.listen((newToken) {
      final uid = _currentUserId;
      if (uid != null) {
        _upload(uid, newToken);
      }
    });
  }

  Future<void> _uploadCurrentToken() async {
    final uid = _currentUserId;
    if (uid == null) return;
    final token = await _notificationService.fcmToken;
    if (token != null) {
      await _upload(uid, token);
    }
  }

  Future<void> _upload(String uid, String token) async {
    final result = await _updateFcmTokenUseCase(
      UpdateFCMParams(userId: uid, token: token),
    );
    result.fold(
      // Fire-and-forget: a failed token upload must never disturb the UX.
      // Log it; the next login or rotation retries naturally.
      (failure) => debugPrint('FCM token upload failed: ${failure.message}'),
      (_) => debugPrint('FCM token registered for $uid'),
    );
  }

  void dispose() {
    _authSub?.cancel();
    _tokenSub?.cancel();
  }
}
