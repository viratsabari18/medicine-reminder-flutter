import 'package:equatable/equatable.dart';
import 'package:medicine_reminder/domain/entities/dose_occurrence.dart';
import 'package:medicine_reminder/domain/usecases/statistics/get_dashboard_stats_usecase.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

class DashboardInitial extends DashboardState {
  const DashboardInitial();
}

class DashboardLoading extends DashboardState {
  const DashboardLoading();
}

class DashboardLoaded extends DashboardState {
  final DashboardStats stats;
  final List<DoseOccurrence> todaysOccurrences;

  const DashboardLoaded({
    required this.stats,
    required this.todaysOccurrences,
  });

  @override
  List<Object?> get props => [stats, todaysOccurrences];
}

class DashboardError extends DashboardState {
  final String message;

  const DashboardError({
    required this.message,
  });

  @override
  List<Object?> get props => [message];
}