import 'package:medicine_reminder/domain/entities/dose_occurrence.dart';
import 'package:medicine_reminder/domain/repositories/reminder_repository.dart';

class GetDoseOccurrencesUseCase {
  final ReminderRepository repository;

  GetDoseOccurrencesUseCase(this.repository);

  Future<List<DoseOccurrence>> call() async {
    return await repository.getAllOccurrences();
  }
}