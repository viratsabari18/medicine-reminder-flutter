import 'package:equatable/equatable.dart';
import 'package:medicine_reminder/domain/entities/dose_occurrence.dart';

abstract class ReminderState extends Equatable {
  const ReminderState();

  @override
  List<Object?> get props => [];
}

class ReminderInitial extends ReminderState {
  const ReminderInitial();
}

class ReminderLoading extends ReminderState {
  const ReminderLoading();
}

class ReminderLoaded extends ReminderState {
  final List<DoseOccurrence> occurrences;
  final String? highlightedId;

  const ReminderLoaded({
    required this.occurrences,
    this.highlightedId,
  });

  @override
  List<Object?> get props => [occurrences, highlightedId];
}

class ReminderActionSuccess extends ReminderState {
  final String message;
  const ReminderActionSuccess({required this.message});
  @override
  List<Object?> get props => [message];
}

class ReminderError extends ReminderState {
  final String message;
  const ReminderError({required this.message});
  @override
  List<Object?> get props => [message];
}