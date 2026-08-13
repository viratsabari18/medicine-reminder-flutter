import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/domain/entities/dose.dart';
import 'package:medicine_reminder/domain/entities/medicine.dart';
import 'package:medicine_reminder/domain/usecases/medicine/get_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/medicine/update_medicine_usecase.dart';
import 'package:medicine_reminder/presentation/medicine/edit/bloc/edit_medicine_event.dart';
import 'package:medicine_reminder/presentation/medicine/edit/bloc/edit_medicine_state.dart';

class EditMedicineBloc extends Bloc<EditMedicineEvent, EditMedicineState> {
  final GetMedicineUseCase getMedicineUseCase;
  final UpdateMedicineUseCase updateMedicineUseCase;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  String? medicineId;
  String name = '';
  String description = '';
  String strength = '';
  DateTime? startDate;
  DateTime? endDate;
List<Dose> doses = [];

  EditMedicineBloc({
    required this.getMedicineUseCase,
    required this.updateMedicineUseCase,
  }) : super(const EditMedicineInitial()) {
    on<LoadMedicineForEdit>(_onLoadMedicine);
    on<EditMedicineNameChanged>(_onNameChanged);
    on<EditMedicineDescriptionChanged>(_onDescriptionChanged);
    on<EditMedicineStrengthChanged>(_onStrengthChanged);
    on<EditMedicineStartDateChanged>(_onStartDateChanged);
    on<EditMedicineEndDateChanged>(_onEndDateChanged);
    on<UpdateMedicineSubmitted>(_onUpdateSubmitted);
  }

  Future<void> _onLoadMedicine(
    LoadMedicineForEdit event,
    Emitter<EditMedicineState> emit,
  ) async {
    emit(const EditMedicineLoading());
    try {
      medicineId = event.medicineId;
      final medicine = await getMedicineUseCase.call(event.medicineId);
      if (medicine != null) {
        name = medicine.name;
        description = medicine.description;
        strength = medicine.strength;
        startDate = medicine.startDate;
        endDate = medicine.endDate;
        doses = medicine.doses;
        emit(EditMedicineLoaded(medicine: medicine));
      } else {
        emit(const EditMedicineError(message: 'Medicine not found'));
      }
    } catch (e) {
      emit(EditMedicineError(message: e.toString()));
    }
  }

  void _onNameChanged(
    EditMedicineNameChanged event,
    Emitter<EditMedicineState> emit,
  ) {
    name = event.name;
    _updateState(emit);
  }

  void _onDescriptionChanged(
    EditMedicineDescriptionChanged event,
    Emitter<EditMedicineState> emit,
  ) {
    description = event.description;
    _updateState(emit);
  }

  void _onStrengthChanged(
    EditMedicineStrengthChanged event,
    Emitter<EditMedicineState> emit,
  ) {
    strength = event.strength;
    _updateState(emit);
  }

  void _onStartDateChanged(
    EditMedicineStartDateChanged event,
    Emitter<EditMedicineState> emit,
  ) {
    startDate = event.date;
    _updateState(emit);
  }

  void _onEndDateChanged(
    EditMedicineEndDateChanged event,
    Emitter<EditMedicineState> emit,
  ) {
    endDate = event.date;
    _updateState(emit);
  }

  void _updateState(Emitter<EditMedicineState> emit) {
    if (medicineId != null) {
      final updatedMedicine = Medicine(
        id: medicineId!,
        name: name,
        description: description,
        type: '', // Preserve type
        strength: strength,
        startDate: startDate ?? DateTime.now(),
        endDate: endDate,
        doses: doses,
        isActive: true,
        isOngoing: endDate == null,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      emit(EditMedicineLoaded(medicine: updatedMedicine));
    }
  }

  Future<void> _onUpdateSubmitted(
    UpdateMedicineSubmitted event,
    Emitter<EditMedicineState> emit,
  ) async {
    if (medicineId == null) {
      emit(const EditMedicineError(message: 'No medicine loaded'));
      return;
    }

    // Validate
    if (name.isEmpty) {
      emit(const EditMedicineError(message: 'Please enter medicine name'));
      return;
    }
    if (strength.isEmpty) {
      emit(const EditMedicineError(message: 'Please enter strength'));
      return;
    }
    if (startDate == null) {
      emit(const EditMedicineError(message: 'Please select start date'));
      return;
    }
    if (endDate != null && endDate!.isBefore(startDate!)) {
      emit(const EditMedicineError(message: 'End date must be after start date'));
      return;
    }

    emit(const EditMedicineLoading());

    try {
      final updatedMedicine = Medicine(
        id: medicineId!,
        name: name,
        description: description,
        type: '', // Preserve type
        strength: strength,
        startDate: startDate!,
        endDate: endDate,
        doses: doses,
        isActive: true,
        isOngoing: endDate == null,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await updateMedicineUseCase.call(updatedMedicine);
      emit(const EditMedicineSuccess());
    } catch (e) {
      emit(EditMedicineError(message: e.toString()));
    }
  }
}