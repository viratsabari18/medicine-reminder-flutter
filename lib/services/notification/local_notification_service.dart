import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:medicine_reminder/core/constants/notification_constants.dart';
import 'package:medicine_reminder/domain/enums/notification_action.dart';
import 'package:timezone/timezone.dart' as tz;

class LocalNotificationService {
  static final LocalNotificationService _instance =
      LocalNotificationService._internal();

  factory LocalNotificationService() => _instance;

  LocalNotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  bool _isInitialized = false;
  bool _isPermissionGranted = false;

  StreamController<NotificationResponse>? _responseController;

  /// Stream for notification responses/actions.
  Stream<NotificationResponse> get onNotificationResponse {
    _responseController ??=
        StreamController<NotificationResponse>.broadcast();

    return _responseController!.stream;
  }

  // ---------------------------------------------------------------------------
  // INITIALIZATION
  // ---------------------------------------------------------------------------

  Future<void> initialize() async {
    if (_isInitialized) {
      return;
    }

    try {
      // -----------------------------------------------------------------------
      // Android initialization
      // -----------------------------------------------------------------------

      const AndroidInitializationSettings androidSettings =
          AndroidInitializationSettings(
        NotificationConstants.smallIcon,
      );

      // -----------------------------------------------------------------------
      // iOS / macOS initialization
      // -----------------------------------------------------------------------

      final DarwinInitializationSettings darwinSettings =
          DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
        defaultPresentAlert: true,
        defaultPresentBadge: true,
        defaultPresentSound: true,

        // Register iOS notification categories/actions.
        notificationCategories: <DarwinNotificationCategory>[
          DarwinNotificationCategory(
            NotificationConstants.iosCategory,
            actions: <DarwinNotificationAction>[
              DarwinNotificationAction.plain(
                NotificationConstants.actionTaken,
                NotificationConstants.actionTakenLabel,
                options: <DarwinNotificationActionOption>{
                  DarwinNotificationActionOption.foreground,
                },
              ),
              DarwinNotificationAction.plain(
                NotificationConstants.actionSnooze,
                NotificationConstants.actionSnoozeLabel,
                options: <DarwinNotificationActionOption>{
                  DarwinNotificationActionOption.foreground,
                },
              ),
              DarwinNotificationAction.plain(
                NotificationConstants.actionSkip,
                NotificationConstants.actionSkipLabel,
                options: <DarwinNotificationActionOption>{
                  DarwinNotificationActionOption.foreground,
                },
              ),
            ],
          ),
        ],
      );

      // -----------------------------------------------------------------------
      // Initialization settings
      // -----------------------------------------------------------------------

      final InitializationSettings settings = InitializationSettings(
        android: androidSettings,
        iOS: darwinSettings,
        macOS: darwinSettings,
      );

      // -----------------------------------------------------------------------
      // Initialize plugin
      // -----------------------------------------------------------------------

      await _notifications.initialize(
         settings,
        onDidReceiveNotificationResponse: _onNotificationResponse,
        onDidReceiveBackgroundNotificationResponse:
            _onBackgroundNotificationResponse,
      );

      // -----------------------------------------------------------------------
      // Create Android notification channels
      // -----------------------------------------------------------------------

      await _createNotificationChannels();

      // -----------------------------------------------------------------------
      // Request permissions
      // -----------------------------------------------------------------------

      await _requestPermissions();

      _isInitialized = true;
    } catch (e) {
      _isInitialized = false;
      _isPermissionGranted = false;
    }
  }

  // ---------------------------------------------------------------------------
  // ANDROID CHANNELS
  // ---------------------------------------------------------------------------

  Future<void> _createNotificationChannels() async {
    try {
      // Main notification channel.
      const AndroidNotificationChannel mainChannel =
          AndroidNotificationChannel(
        NotificationConstants.mainChannelId,
        NotificationConstants.mainChannelName,
        description: NotificationConstants.mainChannelDescription,
        importance: Importance.max,
        playSound: true,
        enableVibration: true,
      );

      // Reminder notification channel.
      const AndroidNotificationChannel reminderChannel =
          AndroidNotificationChannel(
        NotificationConstants.reminderChannelId,
        NotificationConstants.reminderChannelName,
        description: NotificationConstants.reminderChannelDescription,
        importance: Importance.max,
        playSound: true,
        enableVibration: true,
      );

      // Update notification channel.
      const AndroidNotificationChannel updateChannel =
          AndroidNotificationChannel(
        NotificationConstants.updateChannelId,
        NotificationConstants.updateChannelName,
        description: NotificationConstants.updateChannelDescription,
        importance: Importance.high,
        playSound: false,
        enableVibration: false,
      );

      final AndroidFlutterLocalNotificationsPlugin? androidPlugin =
          _notifications.resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();

      if (androidPlugin == null) {
        return;
      }

      await androidPlugin.createNotificationChannel(mainChannel);

      await androidPlugin.createNotificationChannel(reminderChannel);

      await androidPlugin.createNotificationChannel(updateChannel);
    } catch (e) {
      // Ignore channel creation errors.
    }
  }

  // ---------------------------------------------------------------------------
  // PERMISSIONS
  // ---------------------------------------------------------------------------

  Future<void> _requestPermissions() async {
    try {
      bool androidPermission = true;
      bool iosPermission = true;

      // -----------------------------------------------------------------------
      // Android
      // -----------------------------------------------------------------------

      final AndroidFlutterLocalNotificationsPlugin? androidPlugin =
          _notifications.resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();

      if (androidPlugin != null) {
        final bool? result =
            await androidPlugin.requestNotificationsPermission();

        androidPermission = result ?? false;
      }

      // -----------------------------------------------------------------------
      // iOS
      // -----------------------------------------------------------------------

      final IOSFlutterLocalNotificationsPlugin? iosPlugin =
          _notifications.resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>();

      if (iosPlugin != null) {
        final bool? result = await iosPlugin.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );

        iosPermission = result ?? false;
      }

      // -----------------------------------------------------------------------
      // macOS
      // -----------------------------------------------------------------------

      final MacOSFlutterLocalNotificationsPlugin? macOSPlugin =
          _notifications.resolvePlatformSpecificImplementation<
              MacOSFlutterLocalNotificationsPlugin>();

      if (macOSPlugin != null) {
        final bool? result = await macOSPlugin.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );

        iosPermission = result ?? false;
      }

      _isPermissionGranted = androidPermission && iosPermission;
    } catch (e) {
      _isPermissionGranted = false;
    }
  }

  // ---------------------------------------------------------------------------
  // NOTIFICATION RESPONSE
  // ---------------------------------------------------------------------------

  void _onNotificationResponse(NotificationResponse response) {
    if (_responseController != null &&
        !_responseController!.isClosed) {
      _responseController!.add(response);
    }
  }

  // ---------------------------------------------------------------------------
  // BACKGROUND RESPONSE
  // ---------------------------------------------------------------------------

  @pragma('vm:entry-point')
  static void _onBackgroundNotificationResponse(
    NotificationResponse response,
  ) {
    // Background notification action handling.
    //
    // Do not access BuildContext or UI from here.
    //
    // You can process the response here or pass it to your
    // application's background handling mechanism.
  }

  // ---------------------------------------------------------------------------
  // PAYLOAD
  // ---------------------------------------------------------------------------

  String? _buildPayload(Map<String, dynamic>? payload) {
    if (payload == null || payload.isEmpty) {
      return null;
    }

    try {
      final Map<String, String> stringPayload = payload.map(
        (key, value) => MapEntry(
          key,
          value.toString(),
        ),
      );

      return Uri(
        queryParameters: stringPayload,
      ).query;
    } catch (e) {
      return null;
    }
  }

  // ---------------------------------------------------------------------------
  // ANDROID NOTIFICATION DETAILS
  // ---------------------------------------------------------------------------

  AndroidNotificationDetails _getAndroidNotificationDetails({
    required String channelId,
    required String channelName,
    required String channelDescription,
    String? sound,
    bool vibrationEnabled = true,
    bool includeActions = false,
  }) {
    return AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.max,
      priority: Priority.high,

      // Custom sound must be a raw Android resource.
      sound: sound != null && sound.isNotEmpty
          ? RawResourceAndroidNotificationSound(sound)
          : null,

      enableVibration: vibrationEnabled,

 vibrationPattern: vibrationEnabled
    ? Int64List.fromList(
        NotificationConstants.vibrationPattern,
      )
    : null,
      styleInformation: const BigTextStyleInformation(''),

      category: AndroidNotificationCategory.reminder,

      visibility: NotificationVisibility.public,

      actions: includeActions
          ? _getAndroidActions()
          : <AndroidNotificationAction>[],
    );
  }

  // ---------------------------------------------------------------------------
  // iOS NOTIFICATION DETAILS
  // ---------------------------------------------------------------------------

  DarwinNotificationDetails _getDarwinNotificationDetails({
    String? sound,
  }) {
    return DarwinNotificationDetails(
      sound: sound != null && sound.isNotEmpty
          ? '$sound.caf'
          : 'default.caf',
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      categoryIdentifier: NotificationConstants.iosCategory,
    );
  }

  // ---------------------------------------------------------------------------
  // SHOW IMMEDIATE NOTIFICATION
  // ---------------------------------------------------------------------------

  Future<void> showImmediateNotification({
    required int id,
    required String title,
    required String body,
    String? sound,
    bool? vibrationEnabled,
    Map<String, dynamic>? payload,
    bool isReminder = true,
  }) async {
    try {
      if (!_isInitialized) {
        await initialize();
      }

      if (!_isPermissionGranted) {
        return;
      }

      final String channelId = isReminder
          ? NotificationConstants.reminderChannelId
          : NotificationConstants.mainChannelId;

      final String channelName = isReminder
          ? NotificationConstants.reminderChannelName
          : NotificationConstants.mainChannelName;

      final String channelDescription = isReminder
          ? NotificationConstants.reminderChannelDescription
          : NotificationConstants.mainChannelDescription;

      final AndroidNotificationDetails androidDetails =
          _getAndroidNotificationDetails(
        channelId: channelId,
        channelName: channelName,
        channelDescription: channelDescription,
        sound: sound,
        vibrationEnabled: vibrationEnabled ?? true,
        includeActions: isReminder,
      );

      final DarwinNotificationDetails darwinDetails =
          _getDarwinNotificationDetails(
        sound: sound,
      );

      final NotificationDetails details = NotificationDetails(
        android: androidDetails,
        iOS: darwinDetails,
        macOS: darwinDetails,
      );

 await _notifications.show(
  id,
  title,
  body,
  details,
  payload: _buildPayload(payload),
);
    } catch (e) {
      // Ignore notification errors.
    }
  }

  // ---------------------------------------------------------------------------
  // SCHEDULE NOTIFICATION
  // ---------------------------------------------------------------------------

  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledTime,
    String? sound,
    bool? vibrationEnabled,
    Map<String, dynamic>? payload,
    bool isReminder = true,
  }) async {
    try {
      if (!_isInitialized) {
        await initialize();
      }

      if (!_isPermissionGranted) {
        return;
      }

      // Don't schedule a notification in the past.
      if (scheduledTime.isBefore(DateTime.now())) {
        return;
      }

      // Cancel existing notification with same ID.
      await cancelNotification(id);

      final String channelId = isReminder
          ? NotificationConstants.reminderChannelId
          : NotificationConstants.mainChannelId;

      final String channelName = isReminder
          ? NotificationConstants.reminderChannelName
          : NotificationConstants.mainChannelName;

      final String channelDescription = isReminder
          ? NotificationConstants.reminderChannelDescription
          : NotificationConstants.mainChannelDescription;

      final AndroidNotificationDetails androidDetails =
          _getAndroidNotificationDetails(
        channelId: channelId,
        channelName: channelName,
        channelDescription: channelDescription,
        sound: sound,
        vibrationEnabled: vibrationEnabled ?? true,
        includeActions: isReminder,
      );

      final DarwinNotificationDetails darwinDetails =
          _getDarwinNotificationDetails(
        sound: sound,
      );

      final NotificationDetails details = NotificationDetails(
        android: androidDetails,
        iOS: darwinDetails,
        macOS: darwinDetails,
      );

      // Convert DateTime to TZDateTime.
      final tz.TZDateTime scheduledDate = tz.TZDateTime.from(
        scheduledTime,
        tz.local,
      );

    await _notifications.zonedSchedule(
  id,
  title,
  body,
  scheduledDate,
  details,
  uiLocalNotificationDateInterpretation:
      UILocalNotificationDateInterpretation.absoluteTime,
  androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
  payload: _buildPayload(payload),
);
    } catch (e) {
      // Ignore scheduling errors.
    }
  }

  // ---------------------------------------------------------------------------
  // CANCEL ONE NOTIFICATION
  // ---------------------------------------------------------------------------

  Future<void> cancelNotification(int id) async {
    try {
      await _notifications.cancel( id);
    } catch (e) {
      // Ignore error.
    }
  }

  // ---------------------------------------------------------------------------
  // CANCEL ALL NOTIFICATIONS
  // ---------------------------------------------------------------------------

  Future<void> cancelAllNotifications() async {
    try {
      await _notifications.cancelAll();
    } catch (e) {
      // Ignore error.
    }
  }

  // ---------------------------------------------------------------------------
  // GET PENDING NOTIFICATIONS
  // ---------------------------------------------------------------------------

  Future<List<PendingNotificationRequest>>
      getPendingNotifications() async {
    try {
      return await _notifications.pendingNotificationRequests();
    } catch (e) {
      return <PendingNotificationRequest>[];
    }
  }

  // ---------------------------------------------------------------------------
  // CHECK NOTIFICATION PERMISSION
  // ---------------------------------------------------------------------------

  Future<bool> isNotificationEnabled() async {
    try {
      if (!_isInitialized) {
        await initialize();
      }

      // Check Android directly.
      final AndroidFlutterLocalNotificationsPlugin? androidPlugin =
          _notifications.resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();

      if (androidPlugin != null) {
        final bool? enabled =
            await androidPlugin.areNotificationsEnabled();

        return enabled ?? _isPermissionGranted;
      }

      return _isPermissionGranted;
    } catch (e) {
      return false;
    }
  }

  // ---------------------------------------------------------------------------
  // ANDROID ACTIONS
  // ---------------------------------------------------------------------------

 List<AndroidNotificationAction> _getAndroidActions() {
  return <AndroidNotificationAction>[
    const AndroidNotificationAction(
      NotificationConstants.actionTaken,
      NotificationConstants.actionTakenLabel,
      showsUserInterface: true,
      cancelNotification: true,
    ),

    const AndroidNotificationAction(
      NotificationConstants.actionSnooze,
      NotificationConstants.actionSnoozeLabel,
      showsUserInterface: true,
      cancelNotification: true,
    ),

    const AndroidNotificationAction(
      NotificationConstants.actionSkip,
      NotificationConstants.actionSkipLabel,
      showsUserInterface: true,
      cancelNotification: true,
    ),
  ];
}
  // ---------------------------------------------------------------------------
  // iOS ACTIONS
  // ---------------------------------------------------------------------------

  List<DarwinNotificationAction> _getIOSActions() {
    return <DarwinNotificationAction>[
      DarwinNotificationAction.plain(
        NotificationConstants.actionTaken,
        NotificationConstants.actionTakenLabel,
        options: <DarwinNotificationActionOption>{
          DarwinNotificationActionOption.foreground,
        },
      ),

      DarwinNotificationAction.plain(
        NotificationConstants.actionSnooze,
        NotificationConstants.actionSnoozeLabel,
        options: <DarwinNotificationActionOption>{
          DarwinNotificationActionOption.foreground,
        },
      ),

      DarwinNotificationAction.plain(
        NotificationConstants.actionSkip,
        NotificationConstants.actionSkipLabel,
        options: <DarwinNotificationActionOption>{
          DarwinNotificationActionOption.foreground,
        },
      ),
    ];
  }

  // ---------------------------------------------------------------------------
  // DISPOSE
  // ---------------------------------------------------------------------------

  Future<void> dispose() async {
    try {
      if (_responseController != null &&
          !_responseController!.isClosed) {
        await _responseController!.close();
      }

      _responseController = null;

      _isInitialized = false;
      _isPermissionGranted = false;
    } catch (e) {
      // Ignore error.
    }
  }
}