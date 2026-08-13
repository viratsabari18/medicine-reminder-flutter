import 'package:medicine_reminder/domain/entities/dose_occurrence.dart';
import 'package:medicine_reminder/domain/repositories/reminder_repository.dart';

class GetTodaysOccurrencesUseCase {
  final ReminderRepository repository;

  GetTodaysOccurrencesUseCase(this.repository);

  Future<List<DoseOccurrence>> call() async {
    return await repository.getTodaysOccurrences();
  }
}