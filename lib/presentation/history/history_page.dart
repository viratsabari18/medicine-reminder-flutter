import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/get_dose_occurrences_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/get_occurrences_by_date_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/get_occurrences_by_status_usecase.dart';
import 'package:medicine_reminder/domain/usecases/medicine/search_medicines_usecase.dart';
import 'package:medicine_reminder/presentation/history/bloc/history_bloc.dart';
import 'package:medicine_reminder/presentation/history/bloc/history_event.dart';
import 'package:medicine_reminder/presentation/history/history_screen.dart';
import 'package:medicine_reminder/injection/dependency_injection.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HistoryBloc(
        getDoseOccurrencesUseCase: getIt<GetDoseOccurrencesUseCase>(),
        getOccurrencesByDateUseCase: getIt<GetOccurrencesByDateUseCase>(),
        getOccurrencesByStatusUseCase: getIt<GetOccurrencesByStatusUseCase>(),
        searchMedicinesUseCase: getIt<SearchMedicinesUseCase>(),
      )..add(const LoadHistory()),
      child: const HistoryScreen(),
    );
  }
}