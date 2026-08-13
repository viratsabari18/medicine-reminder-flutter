import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/domain/entities/dose_occurrence.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/get_todays_occurrences_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/take_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/skip_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/snooze_medicine_usecase.dart';
import 'package:medicine_reminder/presentation/reminder/bloc/reminder_event.dart';
import 'package:medicine_reminder/presentation/reminder/bloc/reminder_state.dart';

class ReminderBloc extends Bloc<ReminderEvent, ReminderState> {
  final GetTodaysOccurrencesUseCase getTodaysOccurrencesUseCase;
  final TakeMedicineUseCase takeMedicineUseCase;
  final SkipMedicineUseCase skipMedicineUseCase;
  final SnoozeMedicineUseCase snoozeMedicineUseCase;

  ReminderBloc({
    required this.getTodaysOccurrencesUseCase,
    required this.takeMedicineUseCase,
    required this.skipMedicineUseCase,
    required this.snoozeMedicineUseCase,
  }) : super(const ReminderInitial()) {
    on<LoadReminders>(_onLoadReminders);
    on<TakeReminder>(_onTakeReminder);
    on<SkipReminder>(_onSkipReminder);
    on<SnoozeReminder>(_onSnoozeReminder);
  }

  Future<void> _onLoadReminders(
    LoadReminders event,
    Emitter<ReminderState> emit,
  ) async {
    emit(const ReminderLoading());
    try {
      final occurrences = await getTodaysOccurrencesUseCase.call();
      
      // Sort by time
      occurrences.sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
      
      // Highlight specific occurrence if provided
      String? highlightedId;
      if (event.occurrenceId != null) {
        final exists = occurrences.any((o) => o.id == event.occurrenceId);
        if (exists) {
          highlightedId = event.occurrenceId;
        }
      }
      
      emit(ReminderLoaded(
        occurrences: occurrences,
        highlightedId: highlightedId,
      ));
    } catch (e) {
      emit(ReminderError(message: e.toString()));
    }
  }

  Future<void> _onTakeReminder(
    TakeReminder event,
    Emitter<ReminderState> emit,
  ) async {
    try {
      await takeMedicineUseCase.call(event.occurrenceId);
      emit(const ReminderActionSuccess(message: '✓ Medicine taken!'));
      add(const LoadReminders());
    } catch (e) {
      emit(ReminderError(message: e.toString()));
    }
  }

  Future<void> _onSkipReminder(
    SkipReminder event,
    Emitter<ReminderState> emit,
  ) async {
    try {
      await skipMedicineUseCase.call(event.occurrenceId);
      emit(const ReminderActionSuccess(message: '⏭️ Medicine skipped'));
      add(const LoadReminders());
    } catch (e) {
      emit(ReminderError(message: e.toString()));
    }
  }

  Future<void> _onSnoozeReminder(
    SnoozeReminder event,
    Emitter<ReminderState> emit,
  ) async {
    try {
      await snoozeMedicineUseCase.call(
        event.occurrenceId,
        event.snoozeDuration,
      );
      emit(ReminderActionSuccess(
        message: '⏰ Snoozed for ${event.snoozeDuration.inMinutes} minutes',
      ));
      add(const LoadReminders());
    } catch (e) {
      emit(ReminderError(message: e.toString()));
    }
  }
}