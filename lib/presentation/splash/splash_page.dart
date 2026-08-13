import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/domain/usecases/medicine/get_active_medicines_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/check_missed_occurrences_usecase.dart';
import 'package:medicine_reminder/presentation/splash/bloc/splash_bloc.dart';
import 'package:medicine_reminder/presentation/splash/bloc/splash_event.dart';
import 'package:medicine_reminder/presentation/splash/splash_screen.dart';
import 'package:medicine_reminder/injection/dependency_injection.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SplashBloc(
        getActiveMedicinesUseCase: getIt<GetActiveMedicinesUseCase>(),
        checkMissedOccurrencesUseCase: getIt<CheckMissedOccurrencesUseCase>(),
      )..add(const SplashStarted()),
      child: const SplashScreen(),
    );
  }
}