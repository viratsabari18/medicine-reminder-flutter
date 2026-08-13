import 'package:medicine_reminder/domain/repositories/reminder_repository.dart';

class SkipMedicineUseCase {
  final ReminderRepository repository;

  SkipMedicineUseCase(this.repository);

  Future<void> call(String occurrenceId) async {
    await repository.skipMedicine(occurrenceId);
  }
}