import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/get_todays_occurrences_usecase.dart';
import 'package:medicine_reminder/domain/usecases/statistics/get_dashboard_stats_usecase.dart';
import 'package:medicine_reminder/presentation/dashboard/bloc/dashboard_event.dart';
import 'package:medicine_reminder/presentation/dashboard/bloc/dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetTodaysOccurrencesUseCase getTodaysOccurrencesUseCase;
  final GetDashboardStatsUseCase getDashboardStatsUseCase;

  DashboardBloc({
    required this.getTodaysOccurrencesUseCase,
    required this.getDashboardStatsUseCase,
  }) : super(const DashboardInitial()) {
    on<DashboardStarted>(_onDashboardLoaded);
    on<DashboardRefreshRequested>(_onDashboardRefresh);
  }

  Future<void> _onDashboardLoaded(
    DashboardStarted event,
    Emitter<DashboardState> emit,
  ) async {
    emit(const DashboardLoading());

    try {
      final stats = await getDashboardStatsUseCase.call();

      final todaysOccurrences =
          await getTodaysOccurrencesUseCase.call();

      emit(
        DashboardLoaded(
          stats: stats,
          todaysOccurrences: todaysOccurrences,
        ),
      );
    } catch (e) {
      emit(
        DashboardError(
          message: e.toString(),
        ),
      );
    }
  }

  Future<void> _onDashboardRefresh(
    DashboardRefreshRequested event,
    Emitter<DashboardState> emit,
  ) async {
    try {
      final stats = await getDashboardStatsUseCase.call();

      final todaysOccurrences =
          await getTodaysOccurrencesUseCase.call();

      emit(
        DashboardLoaded(
          stats: stats,
          todaysOccurrences: todaysOccurrences,
        ),
      );
    } catch (e) {
      emit(
        DashboardError(
          message: e.toString(),
        ),
      );
    }
  }
}