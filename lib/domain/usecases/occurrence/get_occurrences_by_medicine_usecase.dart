import 'package:medicine_reminder/domain/entities/dose_occurrence.dart';
import 'package:medicine_reminder/domain/repositories/reminder_repository.dart';

class GetOccurrencesByMedicineUseCase {
  final ReminderRepository repository;

  GetOccurrencesByMedicineUseCase(this.repository);

  Future<List<DoseOccurrence>> call(String medicineId) async {
    return await repository.getOccurrencesByMedicine(medicineId);
  }
}