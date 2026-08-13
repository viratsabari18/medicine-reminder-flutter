import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/domain/entities/medicine.dart';
import 'package:medicine_reminder/domain/usecases/medicine/delete_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/medicine/get_active_medicines_usecase.dart';
import 'package:medicine_reminder/domain/usecases/medicine/get_all_medicines_usecase.dart';
import 'package:medicine_reminder/domain/usecases/medicine/pause_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/medicine/resume_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/medicine/search_medicines_usecase.dart';
import 'package:medicine_reminder/presentation/medicine/list/bloc/medicine_list_event.dart';
import 'package:medicine_reminder/presentation/medicine/list/bloc/medicine_list_state.dart';

class MedicineListBloc extends Bloc<MedicineListEvent, MedicineListState> {
  final GetAllMedicinesUseCase getAllMedicinesUseCase;
  final GetActiveMedicinesUseCase getActiveMedicinesUseCase;
  final DeleteMedicineUseCase deleteMedicineUseCase;
  final PauseMedicineUseCase pauseMedicineUseCase;
  final ResumeMedicineUseCase resumeMedicineUseCase;
  final SearchMedicinesUseCase searchMedicinesUseCase;

  MedicineListBloc({
    required this.getAllMedicinesUseCase,
    required this.getActiveMedicinesUseCase,
    required this.deleteMedicineUseCase,
    required this.pauseMedicineUseCase,
    required this.resumeMedicineUseCase,
    required this.searchMedicinesUseCase,
  }) : super(const MedicineListInitial()) {
    on<LoadMedicines>(_onLoadMedicines);
    on<LoadActiveMedicines>(_onLoadActiveMedicines);
    on<DeleteMedicine>(_onDeleteMedicine);
    on<PauseMedicine>(_onPauseMedicine);
    on<ResumeMedicine>(_onResumeMedicine);
    on<SearchMedicines>(_onSearchMedicines);
  }

  Future<void> _onLoadMedicines(
    LoadMedicines event,
    Emitter<MedicineListState> emit,
  ) async {
    emit(const MedicineListLoading());
    try {
      final medicines = await getAllMedicinesUseCase.call();
      emit(MedicineListLoaded(medicines: medicines));
    } catch (e) {
      emit(MedicineListError(message: e.toString()));
    }
  }

  Future<void> _onLoadActiveMedicines(
    LoadActiveMedicines event,
    Emitter<MedicineListState> emit,
  ) async {
    emit(const MedicineListLoading());
    try {
      final medicines = await getActiveMedicinesUseCase.call();
      emit(MedicineListLoaded(medicines: medicines));
    } catch (e) {
      emit(MedicineListError(message: e.toString()));
    }
  }

  Future<void> _onDeleteMedicine(
    DeleteMedicine event,
    Emitter<MedicineListState> emit,
  ) async {
    try {
      await deleteMedicineUseCase.call(event.id);
      add(const LoadMedicines());
    } catch (e) {
      emit(MedicineListError(message: e.toString()));
    }
  }

  Future<void> _onPauseMedicine(
    PauseMedicine event,
    Emitter<MedicineListState> emit,
  ) async {
    try {
      await pauseMedicineUseCase.call(event.id);
      add(const LoadMedicines());
    } catch (e) {
      emit(MedicineListError(message: e.toString()));
    }
  }

  Future<void> _onResumeMedicine(
    ResumeMedicine event,
    Emitter<MedicineListState> emit,
  ) async {
    try {
      await resumeMedicineUseCase.call(event.id);
      add(const LoadMedicines());
    } catch (e) {
      emit(MedicineListError(message: e.toString()));
    }
  }

  Future<void> _onSearchMedicines(
    SearchMedicines event,
    Emitter<MedicineListState> emit,
  ) async {
    if (event.query.isEmpty) {
      add(const LoadMedicines());
      return;
    }
    emit(const MedicineListLoading());
    try {
      final medicines = await searchMedicinesUseCase.call(event.query);
      emit(MedicineListLoaded(medicines: medicines));
    } catch (e) {
      emit(MedicineListError(message: e.toString()));
    }
  }
}