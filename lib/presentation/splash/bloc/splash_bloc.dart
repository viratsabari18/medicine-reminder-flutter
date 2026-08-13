import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/domain/usecases/medicine/get_active_medicines_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/check_missed_occurrences_usecase.dart';
import 'package:medicine_reminder/presentation/splash/bloc/splash_event.dart';
import 'package:medicine_reminder/presentation/splash/bloc/splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final GetActiveMedicinesUseCase getActiveMedicinesUseCase;
  final CheckMissedOccurrencesUseCase checkMissedOccurrencesUseCase;

  SplashBloc({
    required this.getActiveMedicinesUseCase,
    required this.checkMissedOccurrencesUseCase,
  }) : super(const SplashInitial()) {
    on<SplashStarted>(_onSplashStarted);
    on<SplashAnimationComplete>(_onSplashAnimationComplete);
  }

  Future<void> _onSplashStarted(
    SplashStarted event,
    Emitter<SplashState> emit,
  ) async {
    emit(const SplashLoading());
    try {
      // Check for missed occurrences
      await checkMissedOccurrencesUseCase.call();
      
      // Get active medicines
      final activeMedicines = await getActiveMedicinesUseCase.call();
      
      emit(SplashLoaded(
        hasActiveMedicines: activeMedicines.isNotEmpty,
      ));
    } catch (e) {
      emit(SplashError(message: e.toString()));
    }
  }

  Future<void> _onSplashAnimationComplete(
    SplashAnimationComplete event,
    Emitter<SplashState> emit,
  ) async {
    final state = this.state;
    if (state is SplashLoaded) {
      emit(SplashCompleted(
        hasActiveMedicines: state.hasActiveMedicines,
      ));
    } else if (state is SplashError) {
      // Even on error, complete with default
      emit(const SplashCompleted(hasActiveMedicines: false));
    }
  }
}