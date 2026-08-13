import 'package:medicine_reminder/domain/repositories/reminder_repository.dart';

class CheckMissedOccurrencesUseCase {
  final ReminderRepository repository;

  CheckMissedOccurrencesUseCase(this.repository);

  Future<void> call() async {
    final pending = await repository.getPendingOccurrences();
    final now = DateTime.now();
    
    for (var occurrence in pending) {
      if (occurrence.scheduledAt.isBefore(now)) {
        await repository.markAsMissed(occurrence.id);
      }
    }

    final snoozed = await repository.getSnoozedOccurrences();
    for (var occurrence in snoozed) {
      if (occurrence.snoozedUntil != null &&
          occurrence.snoozedUntil!.isBefore(now)) {
        if (occurrence.scheduledAt.isBefore(now)) {
          await repository.markAsMissed(occurrence.id);
        }
      }
    }
  }
}