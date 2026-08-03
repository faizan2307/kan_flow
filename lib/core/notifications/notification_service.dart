import 'package:firebase_messaging/firebase_messaging.dart';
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
    // 1. Permission. iOS: the classic dialog. Android 13+: the
    //    POST_NOTIFICATIONS runtime permission (also surfaced through this
    //    same call). Below 13: granted implicitly.

    final settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    debugPrint('Notification permission: ${settings.authorizationStatus}');

    // 2. Android channel — required API 26+; no channel, no notification.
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
      ),
      onDidReceiveNotificationResponse: (messageResponse) {
        final payload = messageResponse.payload;
        if (payload != null) {
          onNotificationTap?.call(_decodePayload(payload));
        }
      },
    );

    // 4. FOREGROUND messages: FCM hands them to us, we display locally.
    FirebaseMessaging.onBackgroundMessage(_showForegroundNotification);

    // 5. BACKGROUND, notification TAPPED: app resumes, stream fires.
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      onNotificationTap?.call(message.data);
    });

    // 6. TERMINATED, notification TAPPED: app cold-starts; this returns the
    //    launching message exactly once (null on a normal launch).
    final initialMsg = await _firebaseMessaging.getInitialMessage();
    if (initialMsg != null) {
      onNotificationTap?.call(initialMsg.data);
    }
  }

  // ──────────────────────────────────────────────────────────────
  // TOKEN ACCESS (used by the registrar)
  // ──────────────────────────────────────────────────────────────

  Future<String?> get fcmToken => _firebaseMessaging.getToken();

  /// FCM rotates tokens (reinstall, restore, app-data clear). Anyone
  /// targeting a stale token sends into the void — so the registrar
  /// re-uploads on every refresh.

  Future<void> deleteToken() => _firebaseMessaging.deleteToken();

  Stream<String> get onTokenRefresh => _firebaseMessaging.onTokenRefresh;

  // ──────────────────────────────────────────────────────────────
  // FOREGROUND DISPLAY + LOCAL SCHEDULING
  // ──────────────────────────────────────────────────────────────

  Future<void> _showForegroundNotification(RemoteMessage message) async {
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
      ),
      payload: _encodePayload(message.data),
    );
  }

  /// Show an immediate local notification from IN-APP events (Phase 7B's
  /// feed uses this when a notification doc arrives while app is open).
  Future<void> showLocal({
    required String title,
    required String body,
    Map<String, dynamic> data = const {},
  }) async {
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
      ),
      payload: _encodePayload(data),
    );
  }

  String _encodePayload(Map<String, dynamic> data) =>
      data.entries.map((e) => '${e.key}=${e.value}').join(';');

  Map<String, dynamic> _decodePayload(String payload) {
    final map = <String, dynamic>{};
    for (final pair in payload.split(';')) {
      final i = pair.indexOf('=');
      if (i > 0) map[pair.substring(0, i)] = pair.substring(i + 1);
    }
    return map;
  }
}
