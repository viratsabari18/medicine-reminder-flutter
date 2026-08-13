import 'package:medicine_reminder/data/services/notification_service.dart';
import 'package:medicine_reminder/domain/entities/dose_occurrence.dart';
import 'package:medicine_reminder/domain/repositories/medicine_repository.dart';
import 'package:medicine_reminder/domain/repositories/reminder_repository.dart';
import 'package:medicine_reminder/domain/enums/occurrence_status.dart';

class SchedulingService {
  final NotificationService _notificationService;
  final MedicineRepository _medicineRepository;
  final ReminderRepository _reminderRepository;

  SchedulingService(
    this._notificationService,
    this._medicineRepository,
    this._reminderRepository,
  );

  Future<void> scheduleMedicineReminders(String medicineId) async {
    final medicine = await _medicineRepository.getMedicine(medicineId);
    if (medicine == null || !medicine.isActive) return;

    final occurrences = await _reminderRepository.getOccurrencesByMedicine(medicineId);
    
    for (var occurrence in occurrences) {
      if (occurrence.status == OccurrenceStatus.pending ||
          occurrence.status == OccurrenceStatus.snoozed) {
        await _scheduleOccurrence(occurrence);
      }
    }
  }

  Future<void> _scheduleOccurrence(DoseOccurrence occurrence) async {
    final scheduledTime = occurrence.snoozedUntil ?? occurrence.scheduledAt;
    
    if (scheduledTime.isBefore(DateTime.now())) {
      // If scheduled time passed, mark as missed
      await _reminderRepository.markAsMissed(occurrence.id);
      return;
    }

    await _notificationService.scheduleNotification(
      id: occurrence.id,
      title: 'Medicine Reminder',
      body: '${occurrence.medicineName}\n'
          '${occurrence.medicineStrength} • ${occurrence.dose.quantity} ${occurrence.dose.unit}\n'
          '${occurrence.foodInstruction}',
      scheduledTime: scheduledTime,
      payload: {
        'occurrenceId': occurrence.id,
        'medicineId': occurrence.medicineId,
      },
    );
  }

  Future<void> rescheduleAllReminders() async {
    // Cancel all existing notifications
    await _notificationService.cancelAllNotifications();

    // Get all active medicines
    final medicines = await _medicineRepository.getActiveMedicines();
    
    for (var medicine in medicines) {
      await scheduleMedicineReminders(medicine.id);
    }
  }

  Future<void> checkMissedOccurrences() async {
    final pending = await _reminderRepository.getPendingOccurrences();
    
    for (var occurrence in pending) {
      if (occurrence.scheduledAt.isBefore(DateTime.now())) {
        await _reminderRepository.markAsMissed(occurrence.id);
      }
    }

    final snoozed = await _reminderRepository.getSnoozedOccurrences();
    for (var occurrence in snoozed) {
      if (occurrence.snoozedUntil != null &&
          occurrence.snoozedUntil!.isBefore(DateTime.now())) {
        // Snooze expired, check if it should be rescheduled or marked as missed
        if (occurrence.scheduledAt.isBefore(DateTime.now())) {
          await _reminderRepository.markAsMissed(occurrence.id);
        } else {
          // Reschedule for the original time if it's still in the future
          await _scheduleOccurrence(occurrence);
        }
      }
    }
  }

  Future<void> handleSnoozeOccurrence(String occurrenceId, Duration snoozeDuration) async {
    final occurrence = await _reminderRepository.getOccurrence(occurrenceId);
    if (occurrence == null) return;

    // Cancel the existing notification
    await _notificationService.cancelNotification(occurrenceId);

    // Update occurrence status
    await _reminderRepository.snoozeMedicine(occurrenceId, snoozeDuration);

    // Reschedule with snoozed time
    final updatedOccurrence = await _reminderRepository.getOccurrence(occurrenceId);
    if (updatedOccurrence != null) {
      await _scheduleOccurrence(updatedOccurrence);
    }
  }

  Future<void> cancelRemindersForMedicine(String medicineId) async {
    final occurrences = await _reminderRepository.getOccurrencesByMedicine(medicineId);
    for (var occurrence in occurrences) {
      await _notificationService.cancelNotification(occurrence.id);
    }
  }

  Future<void> cleanupOldNotifications() async {
    final allOccurrences = await _reminderRepository.getAllOccurrences();
    final now = DateTime.now();
    
    for (var occurrence in allOccurrences) {
      // Cancel notifications for occurrences that are completed or past
      if (occurrence.status != OccurrenceStatus.pending &&
          occurrence.status != OccurrenceStatus.snoozed) {
        await _notificationService.cancelNotification(occurrence.id);
      } else if (occurrence.scheduledAt.isBefore(now) &&
                 occurrence.status != OccurrenceStatus.missed) {
        await _reminderRepository.markAsMissed(occurrence.id);
        await _notificationService.cancelNotification(occurrence.id);
      }
    }
  }

  // Get upcoming occurrences that need notifications
  Future<List<DoseOccurrence>> getUpcomingReminders({int limit = 20}) async {
    return await _reminderRepository.getUpcomingOccurrences(limit: limit);
  }
}