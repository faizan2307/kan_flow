import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// MUST be a top-level function (not a method, not a closure): when a
/// message arrives with the app TERMINATED or backgrounded, Android spawns
/// a fresh isolate and needs an entry point it can reference by symbol.
/// Keep it minimal — no plugins that need full app init, no UI.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Data-only processing if ever needed. Notification-type messages are
  // displayed by the OS automatically in background/terminated — no code.
  debugPrint('BG message: ${message.messageId}');
}

/// All FCM + local-notification plumbing in one service.
///
/// THE THREE APP STATES (the interview table):
///
///   State       | Who shows the notification      | Tap handling
///   ------------|----------------------------------|---------------------------
///   Foreground  | NOBODY by default -> WE show a   | our local-notif tap
///
///               | local notification (this class)  | callback
///   Background  | The OS (system tray)             | onMessageOpenedApp stream
///   Terminated  | The OS (system tray)             | getInitialMessage() once
///
/// The foreground gap surprises everyone: FCM deliberately does NOT show
/// system notifications while the app is visible — you're expected to
/// decide (in-app banner? badge? local notification?). We bridge to
/// flutter_local_notifications so behavior is consistent.
///
/// NOTE ON THIS PROJECT'S SCOPE: there is no server component (no Cloud
/// Functions — deliberately, to keep this a free/portfolio project), so
/// nothing ever actually SENDS an FCM message. The remote-message paths
/// below (steps 4-6, [fcmToken]) are wired correctly and would work the
/// moment a server started sending, but in practice every in-app
/// notification the user sees comes from [showLocal], called by
/// NotificationsBloc when the Firestore feed gets a new document. Because
/// of that, FCM/APNs permission or token failures (e.g. no Push
/// Notifications capability on a free Apple Developer account) are caught
/// and ignored rather than surfaced — they can never affect the feature
/// that's actually in use.
class NotificationService {
  final FirebaseMessaging _firebaseMessaging;
  final FlutterLocalNotificationsPlugin _localNotifications;

  /// Set by the app shell: called with the message data when the user taps
  /// a notification, so the router can deep-link (e.g. open the board).
  void Function(Map<String, dynamic> data)? onNotificationTap;

  NotificationService({
    required this._firebaseMessaging,
    required this._localNotifications,
  });

  static const _channel = AndroidNotificationChannel(
    "kanflow_default",
    "KanFlow notification",
    description: 'Task assignments and deadline reminders',
    importance: Importance.high,
  );

  // ──────────────────────────────────────────────────────────────
  // INITIALIZATION — call once in main(), after Firebase.initializeApp
  // ──────────────────────────────────────────────────────────────

  Future<void> initialize() async {
    // Skip FCM entirely on web — requires service worker with correct MIME type,
    // which doesn't work on localhost due to rewrite rules. Local notifications
    // are also not supported on web. The notifications feed (Firestore-based)
    // still works and shows in-app via NotificationsBloc.
    if (kIsWeb) {
      debugPrint('NotificationService: skipping FCM/local init on web');
      return;
    }

    // 2. Android channel — required API 26+; no channel, no notification.
    //    Web doesn't support Android/iOS notification channels; skip on web.
    if (!kIsWeb) {
      await _localNotifications
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.createNotificationChannel(_channel);

      // 3. Local-notifications init + tap callback (foreground-shown ones).
      await _localNotifications.initialize(
        settings: InitializationSettings(
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
          iOS: DarwinInitializationSettings(),
          macOS: DarwinInitializationSettings(),
        ),
        onDidReceiveNotificationResponse: (messageResponse) {
          final payload = messageResponse.payload;
          if (payload != null) {
            onNotificationTap?.call(_decodePayload(payload));
          }
        },
      );
    }

    // 4. FOREGROUND messages: FCM hands them to us, we display locally.
    //    (onMessage — NOT onBackgroundMessage, which is for the isolate
    //    entry point above and only fires while the app is NOT foregrounded.)
    FirebaseMessaging.onMessage.listen(_showForegroundNotification);

    // 5. BACKGROUND, notification TAPPED: app resumes, stream fires.
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      onNotificationTap?.call(message.data);
    });

    // 6. TERMINATED, notification TAPPED: app cold-starts; this returns the
    //    launching message exactly once (null on a normal launch).
    try {
      final initialMsg = await _firebaseMessaging.getInitialMessage();
      if (initialMsg != null) {
        onNotificationTap?.call(initialMsg.data);
      }
    } catch (e) {
      debugPrint('getInitialMessage failed (ignored): $e');
    }
  }

  // ──────────────────────────────────────────────────────────────
  // TOKEN ACCESS (used by the registrar)
  // ──────────────────────────────────────────────────────────────

  /// null if unavailable (no Push entitlement, simulator without APNs,
  /// offline, etc.) — callers must treat that as "nothing to upload", not
  /// an error.
  Future<String?> get fcmToken async {
    if (kIsWeb) return null;
    try {
      return await _firebaseMessaging.getToken();
    } catch (e) {
      debugPrint('getToken failed (ignored): $e');
      return null;
    }
  }

  /// FCM rotates tokens (reinstall, restore, app-data clear). Anyone
  /// targeting a stale token sends into the void — so the registrar
  /// re-uploads on every refresh.
  Future<void> deleteToken() async {
    if (kIsWeb) return;
    try {
      await _firebaseMessaging.deleteToken();
    } catch (e) {
      debugPrint('deleteToken failed (ignored): $e');
    }
  }

  Stream<String> get onTokenRefresh {
    if (kIsWeb) return const Stream.empty();
    return _firebaseMessaging.onTokenRefresh;
  }

  // ──────────────────────────────────────────────────────────────
  // FOREGROUND DISPLAY + LOCAL SCHEDULING
  // ──────────────────────────────────────────────────────────────

  Future<void> _showForegroundNotification(RemoteMessage message) async {
    if (kIsWeb) return;
    final notification = message.notification;
    if (notification == null) return;
    await _localNotifications.show(
      id: notification.hashCode,
      title: notification.title,
      body: notification.body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _channel.id,
          _channel.name,
          channelDescription: _channel.description,
          importance: Importance.high,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        ),
        iOS: const DarwinNotificationDetails(),
        macOS: const DarwinNotificationDetails(),
      ),
      payload: _encodePayload(message.data),
    );
  }

  /// Show an immediate local notification from IN-APP events (the
  /// notifications feed uses this when a notification doc arrives while the
  /// app is open — see NotificationsBloc).
  Future<void> showLocal({
    required String title,
    required String body,
    Map<String, dynamic> data = const {},
  }) async {
    if (kIsWeb) return;
    await _localNotifications.show(
      id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title: title,
      body: body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _channel.id,
          _channel.name,
          channelDescription: _channel.description,
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: const DarwinNotificationDetails(),
        macOS: const DarwinNotificationDetails(),
      ),
      payload: _encodePayload(data),
    );
  }

  // JSON-encoded payload: robust to values containing '=' or ';' (a project
  // name, say), unlike a hand-rolled key=value;key=value scheme.
  String _encodePayload(Map<String, dynamic> data) => jsonEncode(data);

  Map<String, dynamic> _decodePayload(String payload) {
    try {
      final decoded = jsonDecode(payload);
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
    } catch (_) {
      // Ignore malformed payloads — tapping shouldn't crash the app.
    }
    return const {};
  }
}
