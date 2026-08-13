import 'package:medicine_reminder/domain/enums/occurrence_status.dart';
import 'package:medicine_reminder/domain/repositories/reminder_repository.dart';

class DailyStats {
  final DateTime date;
  final int totalDoses;
  final int taken;
  final int pending;
  final int skipped;
  final int missed;
  final int snoozed;
  final double adherenceRate;

  DailyStats({
    required this.date,
    required this.totalDoses,
    required this.taken,
    required this.pending,
    required this.skipped,
    required this.missed,
    required this.snoozed,
    required this.adherenceRate,
  });
}

class GetDailyStatsUseCase {
  final ReminderRepository repository;

  GetDailyStatsUseCase(this.repository);

  Future<DailyStats> call(DateTime date) async {
    final occurrences = await repository.getOccurrencesByDate(date);
    
    final taken = occurrences.where((o) => o.status == OccurrenceStatus.taken).length;
    final pending = occurrences.where((o) => o.status == OccurrenceStatus.pending).length;
    final skipped = occurrences.where((o) => o.status == OccurrenceStatus.skipped).length;
    final missed = occurrences.where((o) => o.status == OccurrenceStatus.missed).length;
    final snoozed = occurrences.where((o) => o.status == OccurrenceStatus.snoozed).length;

    final totalDoses = occurrences.length;
    final completedDoses = taken + skipped;
    final adherenceRate = totalDoses > 0 ? (completedDoses / totalDoses) * 100 : 0.0;

    return DailyStats(
      date: date,
      totalDoses: totalDoses,
      taken: taken,
      pending: pending,
      skipped: skipped,
      missed: missed,
      snoozed: snoozed,
      adherenceRate: adherenceRate,
    );
  }
}