import 'package:medicine_reminder/domain/enums/occurrence_status.dart';
import 'package:medicine_reminder/domain/repositories/reminder_repository.dart';
import 'package:medicine_reminder/domain/usecases/statistics/get_daily_stats_usecase.dart';

class WeeklyStats {
  final DateTime startDate;
  final DateTime endDate;
  final int totalDoses;
  final int taken;
  final int skipped;
  final int missed;
  final int snoozed;
  final double adherenceRate;
  final Map<DateTime, DailyStats> dailyStats;

  WeeklyStats({
    required this.startDate,
    required this.endDate,
    required this.totalDoses,
    required this.taken,
    required this.skipped,
    required this.missed,
    required this.snoozed,
    required this.adherenceRate,
    required this.dailyStats,
  });
}

class GetWeeklyStatsUseCase {
  final ReminderRepository repository;
  final GetDailyStatsUseCase getDailyStatsUseCase;

  GetWeeklyStatsUseCase(
    this.repository,
    this.getDailyStatsUseCase,
  );

  Future<WeeklyStats> call(DateTime startDate) async {
    final endDate = startDate.add(const Duration(days: 6));
    final dailyStats = <DateTime, DailyStats>{};
    
    var currentDate = DateTime(startDate.year, startDate.month, startDate.day);
    var totalDoses = 0;
    var totalTaken = 0;
    var totalSkipped = 0;
    var totalMissed = 0;
    var totalSnoozed = 0;

    while (currentDate.isBefore(endDate) || currentDate.isAtSameMomentAs(endDate)) {
      final stats = await getDailyStatsUseCase.call(currentDate);
      dailyStats[currentDate] = stats;
      
      totalDoses += stats.totalDoses;
      totalTaken += stats.taken;
      totalSkipped += stats.skipped;
      totalMissed += stats.missed;
      totalSnoozed += stats.snoozed;
      
      currentDate = currentDate.add(const Duration(days: 1));
    }

    final completedDoses = totalTaken + totalSkipped;
    final adherenceRate = totalDoses > 0 ? (completedDoses / totalDoses) * 100 : 0.0;

    return WeeklyStats(
      startDate: startDate,
      endDate: endDate,
      totalDoses: totalDoses,
      taken: totalTaken,
      skipped: totalSkipped,
      missed: totalMissed,
      snoozed: totalSnoozed,
      adherenceRate: adherenceRate,
      dailyStats: dailyStats,
    );
  }
}