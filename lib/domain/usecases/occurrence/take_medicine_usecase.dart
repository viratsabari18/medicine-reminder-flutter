import 'package:medicine_reminder/domain/repositories/reminder_repository.dart';

class TakeMedicineUseCase {
  final ReminderRepository repository;

  TakeMedicineUseCase(this.repository);

  Future<void> call(String occurrenceId) async {
    await repository.takeMedicine(occurrenceId);
  }
}