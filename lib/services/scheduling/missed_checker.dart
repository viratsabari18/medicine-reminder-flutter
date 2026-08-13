import 'dart:async';
import 'package:medicine_reminder/data/services/vibration_service.dart';
import 'package:medicine_reminder/domain/enums/occurrence_status.dart';
import 'package:medicine_reminder/domain/repositories/reminder_repository.dart';
import 'package:medicine_reminder/domain/repositories/settings_repository.dart';
import 'package:medicine_reminder/services/notification/notification_controller.dart';
import 'package:medicine_reminder/services/sound/sound_player_service.dart';
import 'package:medicine_reminder/services/vibration/vibration_service.dart';

class MissedChecker {
  final ReminderRepository _reminderRepository;
  final SettingsRepository _settingsRepository;
  final NotificationController _notificationController;
  final SoundPlayerService _soundService;
  final VibrationService _vibrationService;

  Timer? _checkerTimer;
  bool _isRunning = false;

  MissedChecker({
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

    // Check immediately
    await _checkMissedOccurrences();

    // Start periodic check (every minute)
    _checkerTimer = Timer.periodic(
      const Duration(minutes: 1),
      (_) => _checkMissedOccurrences(),
    );
  }

  Future<void> stop() async {
    _isRunning = false;
    _checkerTimer?.cancel();
    _checkerTimer = null;
  }

  Future<void> _checkMissedOccurrences() async {
    if (!_isRunning) return;

    try {
      final now = DateTime.now();

      // Check pending occurrences
      final pendingOccurrences = await _reminderRepository.getPendingOccurrences();
      for (var occurrence in pendingOccurrences) {
        if (occurrence.scheduledAt.isBefore(now)) {
          await _reminderRepository.markAsMissed(occurrence.id);
          await _notificationController.cancelReminder(int.parse(occurrence.id));
        }
      }

      // Check snoozed occurrences
      final snoozedOccurrences = await _reminderRepository.getSnoozedOccurrences();
      for (var occurrence in snoozedOccurrences) {
        if (occurrence.snoozedUntil != null && 
            occurrence.snoozedUntil!.isBefore(now)) {
          // Snooze expired
          if (occurrence.scheduledAt.isBefore(now)) {
            // Original time passed, mark as missed
            await _reminderRepository.markAsMissed(occurrence.id);
            await _notificationController.cancelReminder(int.parse(occurrence.id));
          } else {
            // Original time still in future, reschedule
            // The scheduler will handle this
          }
        }
      }

      // Check for occurrences that need to be marked as taken (for statistics)
      // This could be used for adherence tracking
      
    } catch (e) {
      // Log error but continue
    }
  }

  Future<void> checkNow() async {
    await _checkMissedOccurrences();
  }

  Future<void> checkOccurrence(String occurrenceId) async {
    final occurrence = await _reminderRepository.getOccurrence(occurrenceId);
    if (occurrence == null) return;

    final now = DateTime.now();
    if (occurrence.isPending && occurrence.scheduledAt.isBefore(now)) {
      await _reminderRepository.markAsMissed(occurrence.id);
      await _notificationController.cancelReminder(int.parse(occurrenceId));
    }

    if (occurrence.isSnoozed && 
        occurrence.snoozedUntil != null && 
        occurrence.snoozedUntil!.isBefore(now)) {
      if (occurrence.scheduledAt.isBefore(now)) {
        await _reminderRepository.markAsMissed(occurrence.id);
        await _notificationController.cancelReminder(int.parse(occurrenceId));
      }
    }
  }

  Future<void> checkAndNotifyForMissed() async {
    await _checkMissedOccurrences();
    
    // Get missed occurrences from today
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final missedOccurrences = (await _reminderRepository.getOccurrencesByStatus(
      OccurrenceStatus.missed,
    )).where((o) => 
      o.scheduledAt.year == today.year &&
      o.scheduledAt.month == today.month &&
      o.scheduledAt.day == today.day
    ).toList();

    if (missedOccurrences.isNotEmpty) {
      // Notify about missed doses if needed
      final settings = await _settingsRepository.getSettings();
      if (settings.notificationsEnabled) {
        await _notificationController.showImmediateReminder(
          id: DateTime.now().millisecond,
          title: 'Missed Doses',
          body: 'You have ${missedOccurrences.length} missed dose${missedOccurrences.length > 1 ? 's' : ''} today',
          sound: settings.reminderSound != 'default' 
              ? settings.reminderSound 
              : null,
          vibrationEnabled: settings.vibrationEnabled,
        );

        // Play sound and vibrate
        if (settings.reminderSound != 'default') {
          await _soundService.playSound(settings.reminderSound);
        }
        if (settings.vibrationEnabled) {
          await _vibrationService.vibrateAlert();
        }
      }
    }
  }

  void dispose() {
    stop();
  }
}