---
name: push_notifications
title: Push Notifications
description: FCM for remote push, flutter_local_notifications for local alerts, and notification channel abstraction. OPTIONAL — only for apps with push notifications.
---

# Push Notifications

> **OPTIONAL** — only for apps that use Firebase Cloud Messaging or local
> scheduled notifications.

The subsystem has two layers: `PushNotificationService` (FCM remote push) and
`LocalNotificationService` (on-device scheduled/immediate alerts). Both route
notification taps through the deep link system.

## Core Components

- `AppNotificationChannel` — enum that maps app-level notification types to
  Android/iOS platform channel IDs with importance levels.
- `LocalNotificationService` — wraps `flutter_local_notifications`; handles
  scheduling, immediate display, permission requests, and tap-to-deeplink
  dispatch.
- `PushNotificationService` — wraps `firebase_messaging`; handles FCM token
  lifecycle, topic subscriptions, foreground/background/terminated message
  handling, and token refresh sync.

## Rules

- **Request permission at a meaningful moment.** Never request notification
  permission on app launch. Request it when the user performs an action that
  benefits from notifications (e.g., enabling reminders, completing onboarding).
- **Background/terminated handlers must be top-level functions.** Firebase
  requires `@pragma('vm:entry-point')` top-level functions for background
  message handling — do not define them as methods.
- **FCM for server-triggered pushes; local notifications for scheduled/recurring
  alerts.** Do not use FCM for alarms or reminders the device can handle alone.
- **Always dispatch taps through the deep link system.** Both local and remote
  notification taps should create a `DeeplinkIntent` and push it to
  `deeplinkStreamController` so the `DeeplinkObserver` handles session-aware
  routing.
- **Sync FCM token on refresh.** When `onTokenRefresh` fires, wait for session
  readiness, then update the backend with the new token and device ID.
- **Clean up on logout.** Cancel all local notifications, unsubscribe from all
  FCM topics, and delete the FCM token.

## AppNotificationChannel

```dart
enum AppNotificationChannel {
  general(
    id: 'general_notifications',
    name: 'General Notifications',
    description: 'Normal in-app notifications and alerts.',
    importance: Importance.high,
  ),
  moodReminder(
    id: 'mood_reminder_channel',
    name: 'Mood Reminders',
    description: 'Scheduled reminders to log your mood.',
    importance: Importance.high,
  ),
  community(
    id: 'community_channel',
    name: 'Community Updates',
    description: 'Social interactions, replies, and mentions.',
    importance: Importance.defaultImportance,
  );

  const AppNotificationChannel({
    required this.id,
    required this.name,
    required this.description,
    required this.importance,
  });

  final String id;
  final String name;
  final String description;
  final Importance importance;

  AndroidNotificationChannel get toAndroidChannel =>
      AndroidNotificationChannel(id, name,
          description: description, importance: importance);

  static AppNotificationChannel fromId(String? id) {
    return AppNotificationChannel.values.firstWhere(
      (e) => e.id == id,
      orElse: () => AppNotificationChannel.general,
    );
  }
}
```

## LocalNotificationService — Key Patterns

```dart
@LazySingleton(as: LocalNotificationService)
class LocalNotificationServiceImpl implements LocalNotificationService {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  @override
  Future<void> initialize() async {
    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
    );

    await _plugin.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: (response) {
        if (response.payload != null) _parseAndDispatchIntent(response.payload!);
      },
    );

    // Create all channels for Android 8+
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android != null) {
      for (final channel in AppNotificationChannel.values) {
        await android.createNotificationChannel(channel.toAndroidChannel);
      }
    }
  }

  void _parseAndDispatchIntent(String payload) {
    // Parse JSON or plain path and dispatch to deeplink stream
    if (payload.startsWith('/')) {
      deeplinkStreamController.add(DeeplinkIntent(path: payload));
    } else if (payload.startsWith('{')) {
      final data = jsonDecode(payload) as Map<String, dynamic>;
      deeplinkStreamController.add(DeeplinkIntent(
        path: data['link'] as String,
        targetUserId: data['accountId'] as String?,
        extraData: data,
      ));
    }
  }
}
```

## PushNotificationService — FCM Lifecycle

```dart
@override
Future<void> initialize() async {
  if (_initialized) return;
  _initialized = true;

  // Foreground messages → show as local notification
  FirebaseMessaging.onMessage.listen((message) {
    final notification = message.notification;
    if (notification == null) return;
    final channel = AppNotificationChannel.fromId(message.data['channel_id']);
    _localNotificationService.sendNotification(
      id: notification.hashCode,
      title: notification.title ?? '',
      body: notification.body ?? '',
      channel: channel,
      intent: _buildIntent(message.data),
    );
  });

  // Background tap → dispatch deeplink intent
  FirebaseMessaging.onMessageOpenedApp.listen(_parseAndDispatchIntent);

  // Terminated tap → dispatch deeplink intent
  final initial = await FirebaseMessaging.instance.getInitialMessage();
  if (initial != null) _parseAndDispatchIntent(initial);

  // Token refresh → sync with backend after session ready
  FirebaseMessaging.instance.onTokenRefresh.listen((token) async {
    await locator<SessionManager>().ready;
    final deviceId = await locator<DeviceInfoService>().getDeviceId();
    if (deviceId != null) {
      await locator<AuthRepository>().updateFcmToken(
        token: token, deviceId: deviceId,
      );
    }
  });
}
```

## Topic Subscription Sync

```dart
final Set<String> _activeTopics = {};

Future<void> subscribeToTopic(String topic) async {
  await _firebaseMessaging.subscribeToTopic(topic);
  _activeTopics.add(topic);
  await _storageService.saveSubscriptions(_activeTopics.toList());
}

Future<void> unsubscribeFromAllTopics() async {
  await Future.wait(
    _activeTopics.map(_firebaseMessaging.unsubscribeFromTopic),
  );
  _activeTopics.clear();
  await _storageService.saveSubscriptions([]);
}
```

Persist active topics to local storage so they survive app restarts. On logout,
call `unsubscribeFromAllTopics()` then `deleteToken()`.
