import 'package:medicine_reminder/domain/enums/occurrence_status.dart';
import 'package:medicine_reminder/domain/repositories/reminder_repository.dart';
import 'package:medicine_reminder/domain/usecases/statistics/get_daily_stats_usecase.dart';

class MonthlyStats {
  final int year;
  final int month;
  final int totalDoses;
  final int taken;
  final int skipped;
  final int missed;
  final int snoozed;
  final double adherenceRate;
  final Map<int, DailyStats> dailyStats;

  MonthlyStats({
    required this.year,
    required this.month,
    required this.totalDoses,
    required this.taken,
    required this.skipped,
    required this.missed,
    required this.snoozed,
    required this.adherenceRate,
    required this.dailyStats,
  });
}

class GetMonthlyStatsUseCase {
  final ReminderRepository repository;
  final GetDailyStatsUseCase getDailyStatsUseCase;

  GetMonthlyStatsUseCase(
    this.repository,
    this.getDailyStatsUseCase,
  );

  Future<MonthlyStats> call(int year, int month) async {
    final daysInMonth = DateTime(year, month + 1, 0).day;
    final dailyStats = <int, DailyStats>{};
    
    var totalDoses = 0;
    var totalTaken = 0;
    var totalSkipped = 0;
    var totalMissed = 0;
    var totalSnoozed = 0;

    for (int day = 1; day <= daysInMonth; day++) {
      final date = DateTime(year, month, day);
      final stats = await getDailyStatsUseCase.call(date);
      dailyStats[day] = stats;
      
      totalDoses += stats.totalDoses;
      totalTaken += stats.taken;
      totalSkipped += stats.skipped;
      totalMissed += stats.missed;
      totalSnoozed += stats.snoozed;
    }

    final completedDoses = totalTaken + totalSkipped;
    final adherenceRate = totalDoses > 0 ? (completedDoses / totalDoses) * 100 : 0.0;

    return MonthlyStats(
      year: year,
      month: month,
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