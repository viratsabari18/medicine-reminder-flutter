import 'dart:typed_data';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:medicine_reminder/core/constants/app_constants.dart';
import 'package:medicine_reminder/domain/entities/dose_occurrence.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// IMPORTANT: add this to pubspec.yaml if not already present:
///   timezone: ^0.9.4
///
/// Also make sure your Android channel-id / channel-name constants exist in
/// AppConstants (unchanged from your original code).

class NotificationService {
  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    // Timezone database must be initialized before any zonedSchedule call.
    tz_data.initializeTimeZones();
    // Optionally set the actual local timezone here, e.g. via the
    // flutter_timezone package. Falling back to UTC-based local is fine
    // for most use cases if you don't set this.
    // tz.setLocalLocation(tz.getLocation('Asia/Kolkata'));

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // iOS/macOS notification actions must now be registered as
    // "categories" up front, and referenced later by categoryIdentifier.
    final List<DarwinNotificationCategory> darwinCategories =
        <DarwinNotificationCategory>[
      DarwinNotificationCategory(
        'medicine_reminder',
        actions: <DarwinNotificationAction>[
          DarwinNotificationAction.plain(
            'TAKEN',
            '✓ Taken',
            options: <DarwinNotificationActionOption>{
              DarwinNotificationActionOption.foreground,
            },
          ),
          DarwinNotificationAction.plain(
            'SNOOZE',
            'Snooze',
            options: <DarwinNotificationActionOption>{
              DarwinNotificationActionOption.foreground,
            },
          ),
          DarwinNotificationAction.plain(
            'SKIP',
            'Skip',
            options: <DarwinNotificationActionOption>{
              DarwinNotificationActionOption.foreground,
            },
          ),
        ],
      ),
    ];

    final DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      notificationCategories: darwinCategories,
    );

    final InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(
      settings,
      onDidReceiveNotificationResponse: _onNotificationResponse,
    );

    await _requestPermissions();
  }

  Future<void> _requestPermissions() async {
    final AndroidFlutterLocalNotificationsPlugin? androidImpl =
        _notifications.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    // requestPermission() was renamed to requestNotificationsPermission()
    // in current versions of the plugin.
    await androidImpl?.requestNotificationsPermission();
    // If you also schedule exact alarms on Android 12+, request that too:
    await androidImpl?.requestExactAlarmsPermission();

    // Note: the *settings/details* classes were renamed to "Darwin"
    // (DarwinInitializationSettings, DarwinNotificationDetails, etc.),
    // but the plugin implementation classes are still split per-platform:
    // IOSFlutterLocalNotificationsPlugin and MacOSFlutterLocalNotificationsPlugin.
    final IOSFlutterLocalNotificationsPlugin? iosImpl =
        _notifications.resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>();

    await iosImpl?.requestPermissions(
      alert: true,
      badge: true,
      sound: true,
    );

    final MacOSFlutterLocalNotificationsPlugin? macImpl =
        _notifications.resolvePlatformSpecificImplementation<
            MacOSFlutterLocalNotificationsPlugin>();

    await macImpl?.requestPermissions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  Future<void> scheduleNotification({
    required String id,
    required String title,
    required String body,
    required DateTime scheduledTime,
    String? sound,
    bool? vibrationEnabled,
    Map<String, dynamic>? payload,
  }) async {
    await cancelNotification(id);

    if (scheduledTime.isBefore(DateTime.now())) {
      return;
    }

    // zonedSchedule requires a TZDateTime, not a plain DateTime.
    final tz.TZDateTime scheduledDateTime =
        tz.TZDateTime.from(scheduledTime, tz.local);

    final AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      AppConstants.notificationChannelId,
      AppConstants.notificationChannelName,
      channelDescription: AppConstants.notificationChannelDescription,
      importance: Importance.max,
      priority: Priority.high,
      sound:
          sound != null ? RawResourceAndroidNotificationSound(sound) : null,
      enableVibration: vibrationEnabled ?? true,
      // vibrationPattern now requires Int64List, not List<int>.
      vibrationPattern: Int64List.fromList(<int>[0, 500, 250, 500]),
      styleInformation: BigTextStyleInformation(body),
      actions: _getAndroidActions(),
    );

    final DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      sound: sound != null ? '$sound.caf' : 'default.caf',
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      // Actions are no longer passed here directly; they come from the
      // matching DarwinNotificationCategory registered in initialize().
      categoryIdentifier: 'medicine_reminder',
    );

    final NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.zonedSchedule(
      int.parse(id),
      title,
      body,
      scheduledDateTime,
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      payload: payload?.toString(),
    );
  }

  Future<void> showImmediateNotification({
    required String id,
    required String title,
    required String body,
    String? sound,
    bool? vibrationEnabled,
    Map<String, dynamic>? payload,
  }) async {
    final AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      AppConstants.notificationChannelId,
      AppConstants.notificationChannelName,
      channelDescription: AppConstants.notificationChannelDescription,
      importance: Importance.max,
      priority: Priority.high,
      sound:
          sound != null ? RawResourceAndroidNotificationSound(sound) : null,
      enableVibration: vibrationEnabled ?? true,
      vibrationPattern: Int64List.fromList(<int>[0, 500, 250, 500]),
      styleInformation: BigTextStyleInformation(body),
      actions: _getAndroidActions(),
    );

    final DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      sound: sound != null ? '$sound.caf' : 'default.caf',
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      categoryIdentifier: 'medicine_reminder',
    );

    final NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      int.parse(id),
      title,
      body,
      details,
      payload: payload?.toString(),
    );
  }

  Future<void> cancelNotification(String id) async {
    await _notifications.cancel(int.parse(id));
  }

  Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }

  Future<List<PendingNotificationRequest>> getPendingNotifications() async {
    return _notifications.pendingNotificationRequests();
  }

  void _onNotificationResponse(NotificationResponse response) {
    // Handle Taken/Snooze/Skip actions via response.actionId,
    // and read response.payload / response.id as needed.
  }

  List<AndroidNotificationAction> _getAndroidActions() {
    return const <AndroidNotificationAction>[
      AndroidNotificationAction(
        'TAKEN',
        '✓ Taken',
        // `icon` expects an AndroidBitmap, not a raw string.
        // Uncomment and point at a real drawable resource if you have one:
        // icon: DrawableResourceAndroidBitmap('ic_check'),
        showsUserInterface: true,
      ),
      AndroidNotificationAction(
        'SNOOZE',
        'Snooze',
        // icon: DrawableResourceAndroidBitmap('ic_snooze'),
        showsUserInterface: true,
      ),
      AndroidNotificationAction(
        'SKIP',
        'Skip',
        // icon: DrawableResourceAndroidBitmap('ic_close'),
        showsUserInterface: true,
      ),
    ];
  }
}