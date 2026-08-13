import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/get_todays_occurrences_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/take_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/skip_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/snooze_medicine_usecase.dart';
import 'package:medicine_reminder/presentation/reminder/bloc/reminder_bloc.dart';
import 'package:medicine_reminder/presentation/reminder/bloc/reminder_event.dart';
import 'package:medicine_reminder/presentation/reminder/reminder_screen.dart';
import 'package:medicine_reminder/injection/dependency_injection.dart';

class ReminderPage extends StatelessWidget {
  final String? occurrenceId;

  const ReminderPage({super.key, this.occurrenceId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReminderBloc(
        getTodaysOccurrencesUseCase: getIt<GetTodaysOccurrencesUseCase>(),
        takeMedicineUseCase: getIt<TakeMedicineUseCase>(),
        skipMedicineUseCase: getIt<SkipMedicineUseCase>(),
        snoozeMedicineUseCase: getIt<SnoozeMedicineUseCase>(),
      )..add(LoadReminders(occurrenceId: occurrenceId)),
      child: const ReminderScreen(),
    );
  }
}