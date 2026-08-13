import 'package:medicine_reminder/domain/repositories/reminder_repository.dart';

class SnoozeMedicineUseCase {
  final ReminderRepository repository;

  SnoozeMedicineUseCase(this.repository);

  Future<void> call(String occurrenceId, Duration snoozeDuration) async {
    await repository.snoozeMedicine(occurrenceId, snoozeDuration);
  }
}