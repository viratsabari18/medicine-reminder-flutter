import 'package:medicine_reminder/domain/entities/dose_occurrence.dart';
import 'package:medicine_reminder/domain/enums/occurrence_status.dart';

abstract class ReminderRepository {
  // Save operations
  Future<void> saveOccurrence(DoseOccurrence occurrence);
  Future<void> saveOccurrences(List<DoseOccurrence> occurrences);

  // Get operations
  Future<DoseOccurrence?> getOccurrence(String id);
  Future<List<DoseOccurrence>> getAllOccurrences();
  Future<List<DoseOccurrence>> getOccurrencesByMedicine(String medicineId);
  Future<List<DoseOccurrence>> getOccurrencesByDate(DateTime date);
  Future<List<DoseOccurrence>> getTodaysOccurrences();
  Future<List<DoseOccurrence>> getOccurrencesByStatus(OccurrenceStatus status);

  // Update operations
  Future<void> updateOccurrenceStatus(
    String id,
    OccurrenceStatus status, {
    DateTime? actionAt,
    DateTime? snoozedUntil,
  });

  // Action operations
  Future<void> takeMedicine(String id);
  Future<void> skipMedicine(String id);
  Future<void> snoozeMedicine(String id, Duration snoozeDuration);
  Future<void> markAsMissed(String id);

  // Query operations
  Future<List<DoseOccurrence>> getPendingOccurrences();
  Future<List<DoseOccurrence>> getSnoozedOccurrences();
  Future<List<DoseOccurrence>> getUpcomingOccurrences({int limit = 10});

  // Delete operations
  Future<void> deleteOccurrence(String id);
  Future<void> deleteOccurrencesByMedicine(String medicineId);

  // Statistics
  Future<int> getOccurrenceCountByStatus(
    OccurrenceStatus status, {
    DateTime? date,
  });
  Future<Map<OccurrenceStatus, int>> getStatusStatistics({DateTime? date});
}