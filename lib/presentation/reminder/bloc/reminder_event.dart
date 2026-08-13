import 'package:equatable/equatable.dart';

abstract class ReminderEvent extends Equatable {
  const ReminderEvent();

  @override
  List<Object?> get props => [];
}

class LoadReminders extends ReminderEvent {
  final String? occurrenceId;
  const LoadReminders({this.occurrenceId});
  @override
  List<Object?> get props => [occurrenceId];
}

class TakeReminder extends ReminderEvent {
  final String occurrenceId;
  const TakeReminder(this.occurrenceId);
  @override
  List<Object?> get props => [occurrenceId];
}

class SkipReminder extends ReminderEvent {
  final String occurrenceId;
  const SkipReminder(this.occurrenceId);
  @override
  List<Object?> get props => [occurrenceId];
}

class SnoozeReminder extends ReminderEvent {
  final String occurrenceId;
  final Duration snoozeDuration;
  const SnoozeReminder(this.occurrenceId, this.snoozeDuration);
  @override
  List<Object?> get props => [occurrenceId, snoozeDuration];
}