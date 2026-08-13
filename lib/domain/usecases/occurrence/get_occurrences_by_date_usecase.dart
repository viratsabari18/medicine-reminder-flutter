import 'package:medicine_reminder/domain/entities/dose_occurrence.dart';
import 'package:medicine_reminder/domain/repositories/reminder_repository.dart';

class GetOccurrencesByDateUseCase {
  final ReminderRepository repository;

  GetOccurrencesByDateUseCase(this.repository);

  Future<List<DoseOccurrence>> call(DateTime date) async {
    return await repository.getOccurrencesByDate(date);
  }
}