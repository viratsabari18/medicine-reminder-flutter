import 'package:medicine_reminder/domain/entities/dose_occurrence.dart';
import 'package:medicine_reminder/domain/enums/occurrence_status.dart';
import 'package:medicine_reminder/domain/repositories/medicine_repository.dart';
import 'package:medicine_reminder/domain/repositories/reminder_repository.dart';

class DashboardStats {
  final int totalMedicines;
  final int activeMedicines;
  final int todaysDoses;
  final int takenDoses;
  final int pendingDoses;
  final int skippedDoses;
  final int missedDoses;
  final int snoozedDoses;
  final double adherenceRate;
  final List<DoseOccurrence> upcomingDoses;

  DashboardStats({
    required this.totalMedicines,
    required this.activeMedicines,
    required this.todaysDoses,
    required this.takenDoses,
    required this.pendingDoses,
    required this.skippedDoses,
    required this.missedDoses,
    required this.snoozedDoses,
    required this.adherenceRate,
    required this.upcomingDoses,
  });
}

class GetDashboardStatsUseCase {
  final MedicineRepository medicineRepository;
  final ReminderRepository reminderRepository;

  GetDashboardStatsUseCase(
    this.medicineRepository,
    this.reminderRepository,
  );

  Future<DashboardStats> call() async {
    final allMedicines = await medicineRepository.getAllMedicines();
    final activeMedicines = allMedicines.where((m) => m.isActive).toList();
    final todaysOccurrences = await reminderRepository.getTodaysOccurrences();
    final upcomingOccurrences = await reminderRepository.getUpcomingOccurrences(limit: 5);

    final taken = todaysOccurrences.where((o) => o.status == OccurrenceStatus.taken).length;
    final pending = todaysOccurrences.where((o) => o.status == OccurrenceStatus.pending).length;
    final skipped = todaysOccurrences.where((o) => o.status == OccurrenceStatus.skipped).length;
    final missed = todaysOccurrences.where((o) => o.status == OccurrenceStatus.missed).length;
    final snoozed = todaysOccurrences.where((o) => o.status == OccurrenceStatus.snoozed).length;

    final totalDoses = todaysOccurrences.length;
    final completedDoses = taken + skipped;
    final adherenceRate = totalDoses > 0 ? (completedDoses / totalDoses) * 100 : 0.0;

    return DashboardStats(
      totalMedicines: allMedicines.length,
      activeMedicines: activeMedicines.length,
      todaysDoses: totalDoses,
      takenDoses: taken,
      pendingDoses: pending,
      skippedDoses: skipped,
      missedDoses: missed,
      snoozedDoses: snoozed,
      adherenceRate: adherenceRate,
      upcomingDoses: upcomingOccurrences,
    );
  }
}