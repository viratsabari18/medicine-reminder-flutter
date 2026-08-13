import 'package:medicine_reminder/domain/entities/dose_occurrence.dart';
import 'package:medicine_reminder/domain/enums/occurrence_status.dart';
import 'package:medicine_reminder/domain/repositories/reminder_repository.dart';

class GetOccurrencesByStatusUseCase {
  final ReminderRepository repository;

  GetOccurrencesByStatusUseCase(this.repository);

  Future<List<DoseOccurrence>> call(OccurrenceStatus status) async {
    return await repository.getOccurrencesByStatus(status);
  }
}