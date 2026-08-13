import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/domain/entities/dose.dart';
import 'package:medicine_reminder/domain/entities/medicine.dart';
import 'package:medicine_reminder/domain/usecases/medicine/add_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/generate_occurrences_usecase.dart';
import 'package:medicine_reminder/presentation/medicine/add/bloc/add_medicine_event.dart';
import 'package:medicine_reminder/presentation/medicine/add/bloc/add_medicine_state.dart';
import 'package:uuid/uuid.dart';

class AddMedicineBloc extends Bloc<AddMedicineEvent, AddMedicineState> {
  final AddMedicineUseCase addMedicineUseCase;
  final GenerateOccurrencesUseCase generateOccurrencesUseCase;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Form data
 int currentStep = 0;

String name = '';
String description = '';
String type = '';
String strength = '';
DateTime? startDate;
DateTime? endDate;
List<Map<String, dynamic>> doses = [];

  AddMedicineBloc({
    required this.addMedicineUseCase,
    required this.generateOccurrencesUseCase,
  }) : super(const AddMedicineInitial(currentStep: 0)) {
    on<AddMedicineNameChanged>(_onNameChanged);
    on<AddMedicineDescriptionChanged>(_onDescriptionChanged);
    on<AddMedicineTypeChanged>(_onTypeChanged);
    on<AddMedicineStrengthChanged>(_onStrengthChanged);
    on<AddMedicineStartDateChanged>(_onStartDateChanged);
    on<AddMedicineEndDateChanged>(_onEndDateChanged);
    on<AddMedicineDoseAdded>(_onDoseAdded);
    on<AddMedicineRemoveDose>(_onRemoveDose);
    on<AddMedicineDosesChanged>(_onDosesChanged);
    on<AddMedicineStepChanged>(_onStepChanged);
    on<AddMedicineSubmitted>(_onSubmitted);
  }

  void _onNameChanged(
    AddMedicineNameChanged event,
    Emitter<AddMedicineState> emit,
  ) {
    name = event.name;
  }

  void _onDescriptionChanged(
    AddMedicineDescriptionChanged event,
    Emitter<AddMedicineState> emit,
  ) {
    description = event.description;
  }

  void _onTypeChanged(
    AddMedicineTypeChanged event,
    Emitter<AddMedicineState> emit,
  ) {
    type = event.type;
  }

  void _onStrengthChanged(
    AddMedicineStrengthChanged event,
    Emitter<AddMedicineState> emit,
  ) {
    strength = event.strength;
  }

  void _onStartDateChanged(
    AddMedicineStartDateChanged event,
    Emitter<AddMedicineState> emit,
  ) {
    startDate = event.date;
  }

  void _onEndDateChanged(
    AddMedicineEndDateChanged event,
    Emitter<AddMedicineState> emit,
  ) {
    endDate = event.date;
  }

void _onDoseAdded(
  AddMedicineDoseAdded event,
  Emitter<AddMedicineState> emit,
) {
  doses.add(event.dose);

  emit(
    AddMedicineDosesUpdated(
      doses: List.from(doses),
    ),
  );
}

void _onRemoveDose(
  AddMedicineRemoveDose event,
  Emitter<AddMedicineState> emit,
) {
  if (event.index >= 0 && event.index < doses.length) {
    doses.removeAt(event.index);

    emit(
      AddMedicineDosesUpdated(
        doses: List.from(doses),
      ),
    );
  }
}

  void _onDosesChanged(
    AddMedicineDosesChanged event,
    Emitter<AddMedicineState> emit,
  ) {
    doses = event.doses;
  }

void _onStepChanged(
  AddMedicineStepChanged event,
  Emitter<AddMedicineState> emit,
) {
  // Validate before moving forward
  if (event.step > 0) {
    if (!_validateCurrentStep(currentStep)) {
      return;
    }
  }

  currentStep = (currentStep + event.step).clamp(0, 2);

  emit(
    AddMedicineStepUpdated(
      currentStep: currentStep,
    ),
  );
}

  bool _validateCurrentStep(int step) {
    switch (step) {
      case 0:
        return _validateBasicInfo();
      case 1:
        return _validateDoses();
      case 2:
        return _validateDates();
      default:
        return true;
    }
  }

  bool _validateBasicInfo() {
    if (name.isEmpty) {
      return false;
    }
    if (type.isEmpty) {
      return false;
    }
    if (strength.isEmpty) {
      return false;
    }
    return true;
  }

  bool _validateDoses() {
    return doses.isNotEmpty;
  }

  bool _validateDates() {
    if (startDate == null) {
      return false;
    }
    if (endDate != null && endDate!.isBefore(startDate!)) {
      return false;
    }
    return true;
  }

  Future<void> _onSubmitted(
    AddMedicineSubmitted event,
    Emitter<AddMedicineState> emit,
  ) async {
    // Validate all steps
    if (!_validateBasicInfo() || !_validateDoses() || !_validateDates()) {
      emit(const AddMedicineError(
        message: 'Please fill all required fields correctly',
      ));
      return;
    }

    emit(const AddMedicineLoading());

    try {
      // Create medicine
      final medicine = Medicine(
        id: const Uuid().v4(),
        name: name,
        description: description,
        type: type,
        strength: strength,
        startDate: startDate!,
        endDate: endDate,
 doses: doses.map((d) {
  return Dose(
    id: const Uuid().v4(),
    time: d['time'],
    quantity: d['quantity'],
    unit: d['unit'],
    foodInstruction: d['foodInstruction'] ?? 'No Instruction',
  );
}).toList(),
        isActive: true,
        isOngoing: endDate == null,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Save medicine
      await addMedicineUseCase.call(medicine);

      // Generate occurrences
      await generateOccurrencesUseCase.call(medicine);

      emit(const AddMedicineSuccess());
    } catch (e) {
      emit(AddMedicineError(message: e.toString()));
    }
  }
}