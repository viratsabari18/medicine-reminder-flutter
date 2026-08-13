import 'package:equatable/equatable.dart';
import 'package:medicine_reminder/domain/entities/dose_occurrence.dart';
import 'package:medicine_reminder/domain/enums/occurrence_status.dart';

abstract class HistoryState extends Equatable {
  const HistoryState();

  @override
  List<Object?> get props => [];
}

class HistoryInitial extends HistoryState {
  const HistoryInitial();
}

class HistoryLoading extends HistoryState {
  const HistoryLoading();
}

class HistoryLoaded extends HistoryState {
  final List<DoseOccurrence> occurrences;
  final OccurrenceStatus? filter;

  const HistoryLoaded({
    required this.occurrences,
    this.filter,
  });

  @override
  List<Object?> get props => [occurrences, filter];
}

class HistoryError extends HistoryState {
  final String message;
  const HistoryError({required this.message});
  @override
  List<Object?> get props => [message];
}