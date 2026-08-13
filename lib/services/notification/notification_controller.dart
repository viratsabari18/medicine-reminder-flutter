import 'dart:async';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:medicine_reminder/core/constants/notification_constants.dart';
import 'package:medicine_reminder/domain/enums/notification_action.dart';
import 'package:medicine_reminder/services/notification/local_notification_service.dart';

class NotificationController {
  final LocalNotificationService _notificationService = LocalNotificationService();
  
  StreamSubscription<NotificationResponse>? _subscription;
  final StreamController<NotificationActionEvent> _actionController = 
      StreamController<NotificationActionEvent>.broadcast();

  Stream<NotificationActionEvent> get onActionReceived => _actionController.stream;

  NotificationController() {
    _init();
  }

  void _init() {
    _subscription = _notificationService.onNotificationResponse.listen(_handleResponse);
  }

  void _handleResponse(NotificationResponse response) {
    final action = response.actionId;
    if (action == null) return;

    final payload = response.payload;
    final occurrenceId = _extractOccurrenceId(payload);

    switch (action) {
      case NotificationConstants.actionTaken:
        _actionController.add(
          NotificationActionEvent.taken(occurrenceId),
        );
        break;
      case NotificationConstants.actionSnooze:
        _actionController.add(
          NotificationActionEvent.snooze(occurrenceId),
        );
        break;
      case NotificationConstants.actionSkip:
        _actionController.add(
          NotificationActionEvent.skip(occurrenceId),
        );
        break;
      default:
        _actionController.add(
          NotificationActionEvent.dismiss(occurrenceId),
        );
    }
  }

  String? _extractOccurrenceId(String? payload) {
    if (payload == null) return null;
    try {
      final params = Uri.splitQueryString(payload);
      return params[NotificationConstants.payloadOccurrenceId];
    } catch (e) {
      return null;
    }
  }

  Future<void> showReminder({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledTime,
    String? sound,
    bool? vibrationEnabled,
    String? occurrenceId,
    String? medicineId,
  }) async {
    final payload = {
      if (occurrenceId != null) 
        NotificationConstants.payloadOccurrenceId: occurrenceId,
      if (medicineId != null) 
        NotificationConstants.payloadMedicineId: medicineId,
    };

    await _notificationService.scheduleNotification(
      id: id,
      title: title,
      body: body,
      scheduledTime: scheduledTime,
      sound: sound,
      vibrationEnabled: vibrationEnabled,
      payload: payload,
      isReminder: true,
    );
  }

  Future<void> showImmediateReminder({
    required int id,
    required String title,
    required String body,
    String? sound,
    bool? vibrationEnabled,
    String? occurrenceId,
    String? medicineId,
  }) async {
    final payload = {
      if (occurrenceId != null) 
        NotificationConstants.payloadOccurrenceId: occurrenceId,
      if (medicineId != null) 
        NotificationConstants.payloadMedicineId: medicineId,
    };

    await _notificationService.showImmediateNotification(
      id: id,
      title: title,
      body: body,
      sound: sound,
      vibrationEnabled: vibrationEnabled,
      payload: payload,
      isReminder: true,
    );
  }

  Future<void> cancelReminder(int id) async {
    await _notificationService.cancelNotification(id);
  }

  Future<void> cancelAllReminders() async {
    await _notificationService.cancelAllNotifications();
  }

  Future<List<PendingNotificationRequest>> getPendingReminders() async {
    return await _notificationService.getPendingNotifications();
  }

  void dispose() {
    _subscription?.cancel();
    _actionController.close();
    _notificationService.dispose();
  }
}

class NotificationActionEvent {
  final NotificationAction action;
  final String? occurrenceId;

  const NotificationActionEvent._({
    required this.action,
    this.occurrenceId,
  });

  factory NotificationActionEvent.taken(String? occurrenceId) {
    return NotificationActionEvent._(
      action: NotificationAction.taken,
      occurrenceId: occurrenceId,
    );
  }

  factory NotificationActionEvent.snooze(String? occurrenceId) {
    return NotificationActionEvent._(
      action: NotificationAction.snooze,
      occurrenceId: occurrenceId,
    );
  }

  factory NotificationActionEvent.skip(String? occurrenceId) {
    return NotificationActionEvent._(
      action: NotificationAction.skip,
      occurrenceId: occurrenceId,
    );
  }

  factory NotificationActionEvent.dismiss(String? occurrenceId) {
    return NotificationActionEvent._(
      action: NotificationAction.dismiss,
      occurrenceId: occurrenceId,
    );
  }
}