import 'dart:async';
import 'package:medicine_reminder/data/services/vibration_service.dart';
import 'package:medicine_reminder/domain/entities/dose_occurrence.dart';
import 'package:medicine_reminder/domain/entities/settings.dart';
import 'package:medicine_reminder/domain/repositories/reminder_repository.dart';
import 'package:medicine_reminder/domain/repositories/settings_repository.dart';
import 'package:medicine_reminder/services/notification/notification_controller.dart';
import 'package:medicine_reminder/services/sound/sound_player_service.dart';
import 'package:medicine_reminder/services/vibration/vibration_service.dart';

class DoseScheduler {
  final ReminderRepository _reminderRepository;
  final SettingsRepository _settingsRepository;
  final NotificationController _notificationController;
  final SoundPlayerService _soundService;
  final VibrationService _vibrationService;

  Timer? _schedulerTimer;
  bool _isRunning = false;

  DoseScheduler({
    required ReminderRepository reminderRepository,
    required SettingsRepository settingsRepository,
    required NotificationController notificationController,
    required SoundPlayerService soundService,
    required VibrationService vibrationService,
  }) : _reminderRepository = reminderRepository,
       _settingsRepository = settingsRepository,
       _notificationController = notificationController,
       _soundService = soundService,
       _vibrationService = vibrationService;

  Future<void> start() async {
    if (_isRunning) return;
    _isRunning = true;

    // Schedule all pending reminders
    await _scheduleAllReminders();

    // Start periodic check (every minute)
    _schedulerTimer = Timer.periodic(
      const Duration(minutes: 1),
      (_) => _checkAndSchedule(),
    );
  }

  Future<void> stop() async {
    _isRunning = false;
    _schedulerTimer?.cancel();
    _schedulerTimer = null;
  }

  Future<void> _checkAndSchedule() async {
    if (!_isRunning) return;
    await _scheduleAllReminders();
  }

  Future<void> _scheduleAllReminders() async {
    try {
      // Get settings
      final settings = await _settingsRepository.getSettings();
      if (!settings.notificationsEnabled) return;

      // Get all pending occurrences that need scheduling
      final pendingOccurrences = await _reminderRepository.getPendingOccurrences();
      final snoozedOccurrences = await _reminderRepository.getSnoozedOccurrences();
      
      final allOccurrences = [...pendingOccurrences, ...snoozedOccurrences];
      final now = DateTime.now();

      for (var occurrence in allOccurrences) {
        final scheduledTime = occurrence.snoozedUntil ?? occurrence.scheduledAt;
        
        // Skip if already passed
        if (scheduledTime.isBefore(now)) {
          // Mark as missed if it's a pending occurrence
          if (occurrence.isPending) {
            await _reminderRepository.markAsMissed(occurrence.id);
          }
          continue;
        }

        // Check if notification already scheduled
        final pendingNotifications = await _notificationController.getPendingReminders();
        final alreadyScheduled = pendingNotifications.any(
          (n) => n.id == int.parse(occurrence.id),
        );

        if (!alreadyScheduled) {
          await _scheduleOccurrence(occurrence, settings);
        }
      }
    } catch (e) {
      // Log error but continue
    }
  }

  Future<void> _scheduleOccurrence(
    DoseOccurrence occurrence,
    Settings settings,
  ) async {
    final scheduledTime = occurrence.snoozedUntil ?? occurrence.scheduledAt;
    
    // Don't schedule if it's in the past
    if (scheduledTime.isBefore(DateTime.now())) {
      return;
    }

    final sound = settings.reminderSound != 'default'
        ? settings.reminderSound
        : null;

    await _notificationController.showReminder(
      id: int.parse(occurrence.id),
      title: 'Medicine Reminder',
      body: '${occurrence.medicineName}\n'
          '${occurrence.medicineStrength} • ${occurrence.dose.quantity} ${occurrence.dose.unit}\n'
          '${occurrence.foodInstruction}',
      scheduledTime: scheduledTime,
      sound: sound,
      vibrationEnabled: settings.vibrationEnabled,
      occurrenceId: occurrence.id,
      medicineId: occurrence.medicineId,
    );
  }

  Future<void> rescheduleOccurrence(String occurrenceId) async {
    final occurrence = await _reminderRepository.getOccurrence(occurrenceId);
    if (occurrence == null) return;

    // Cancel existing notification
    await _notificationController.cancelReminder(int.parse(occurrenceId));

    // Schedule new one
    final settings = await _settingsRepository.getSettings();
    await _scheduleOccurrence(occurrence, settings);
  }

  Future<void> cancelOccurrence(String occurrenceId) async {
    await _notificationController.cancelReminder(int.parse(occurrenceId));
  }

  Future<void> cancelAllOccurrences() async {
    await _notificationController.cancelAllReminders();
  }

  Future<void> refreshSchedules() async {
    await _notificationController.cancelAllReminders();
    await _scheduleAllReminders();
  }

  void dispose() {
    stop();
    _notificationController.dispose();
  }
}