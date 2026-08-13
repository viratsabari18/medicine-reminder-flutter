import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/domain/entities/dose_occurrence.dart';
import 'package:medicine_reminder/domain/enums/occurrence_status.dart';
import 'package:medicine_reminder/domain/usecases/medicine/search_medicines_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/get_dose_occurrences_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/get_occurrences_by_date_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/get_occurrences_by_status_usecase.dart';

import 'package:medicine_reminder/presentation/history/bloc/history_event.dart';
import 'package:medicine_reminder/presentation/history/bloc/history_state.dart';

class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  final GetDoseOccurrencesUseCase getDoseOccurrencesUseCase;
  final GetOccurrencesByDateUseCase getOccurrencesByDateUseCase;
  final GetOccurrencesByStatusUseCase getOccurrencesByStatusUseCase;
  final SearchMedicinesUseCase searchMedicinesUseCase;

  List<DoseOccurrence> _allOccurrences = [];
  OccurrenceStatus? _currentFilter;
  String _currentSearchQuery = '';
  DateTime? _currentDate;

  HistoryBloc({
    required this.getDoseOccurrencesUseCase,
    required this.getOccurrencesByDateUseCase,
    required this.getOccurrencesByStatusUseCase,
    required this.searchMedicinesUseCase,
  }) : super(const HistoryInitial()) {
    on<LoadHistory>(_onLoadHistory);
    on<SearchHistory>(_onSearchHistory);
    on<FilterHistory>(_onFilterHistory);
    on<FilterHistoryByDate>(_onFilterHistoryByDate);
  }

  Future<void> _onLoadHistory(
    LoadHistory event,
    Emitter<HistoryState> emit,
  ) async {
    emit(const HistoryLoading());
    try {
      _allOccurrences = await getDoseOccurrencesUseCase.call();
      _allOccurrences.sort((a, b) => b.scheduledAt.compareTo(a.scheduledAt));
      
      // Apply any existing filters
      _applyFilters(emit);
    } catch (e) {
      emit(HistoryError(message: e.toString()));
    }
  }

  Future<void> _onSearchHistory(
    SearchHistory event,
    Emitter<HistoryState> emit,
  ) async {
    _currentSearchQuery = event.query;
    if (_currentSearchQuery.isEmpty) {
      _applyFilters(emit);
      return;
    }

    emit(const HistoryLoading());
    try {
      // Search across medicine names
      final medicines = await searchMedicinesUseCase.call(event.query);
      final medicineIds = medicines.map((m) => m.id).toList();
      
      final filtered = _allOccurrences
          .where((o) => medicineIds.contains(o.medicineId))
          .toList();
      
      emit(HistoryLoaded(
        occurrences: filtered,
        filter: _currentFilter,
      ));
    } catch (e) {
      emit(HistoryError(message: e.toString()));
    }
  }

  Future<void> _onFilterHistory(
    FilterHistory event,
    Emitter<HistoryState> emit,
  ) async {
    _currentFilter = event.filter;
    _applyFilters(emit);
  }

  Future<void> _onFilterHistoryByDate(
    FilterHistoryByDate event,
    Emitter<HistoryState> emit,
  ) async {
    _currentDate = event.date;
    _applyFilters(emit);
  }

  void _applyFilters(Emitter<HistoryState> emit) {
    List<DoseOccurrence> filtered = List.from(_allOccurrences);

    // Apply status filter
    if (_currentFilter != null) {
      filtered = filtered
          .where((o) => o.status == _currentFilter)
          .toList();
    }

    // Apply date filter
    if (_currentDate != null) {
      filtered = filtered
          .where((o) => 
              o.scheduledAt.year == _currentDate!.year &&
              o.scheduledAt.month == _currentDate!.month &&
              o.scheduledAt.day == _currentDate!.day)
          .toList();
    }

    // Apply search filter
    if (_currentSearchQuery.isNotEmpty) {
      filtered = filtered
          .where((o) => 
              o.medicineName.toLowerCase().contains(_currentSearchQuery.toLowerCase()))
          .toList();
    }

    emit(HistoryLoaded(
      occurrences: filtered,
      filter: _currentFilter,
    ));
  }
}