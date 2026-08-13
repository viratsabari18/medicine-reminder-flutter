import 'package:equatable/equatable.dart';

abstract class AddMedicineState extends Equatable {
  const AddMedicineState();

  @override
  List<Object?> get props => [];
}

class AddMedicineInitial extends AddMedicineState {
  final int currentStep;

  const AddMedicineInitial({
    required this.currentStep,
  });

  @override
  List<Object?> get props => [currentStep];
}

class AddMedicineStepUpdated extends AddMedicineState {
  final int currentStep;

  const AddMedicineStepUpdated({
    required this.currentStep,
  });

  @override
  List<Object?> get props => [currentStep];
}

class AddMedicineDosesUpdated extends AddMedicineState {
  final List<Map<String, dynamic>> doses;

  const AddMedicineDosesUpdated({
    required this.doses,
  });

  @override
  List<Object?> get props => [doses];
}

class AddMedicineLoading extends AddMedicineState {
  const AddMedicineLoading();
}

class AddMedicineSuccess extends AddMedicineState {
  const AddMedicineSuccess();
}

class AddMedicineError extends AddMedicineState {
  final String message;

  const AddMedicineError({
    required this.message,
  });

  @override
  List<Object?> get props => [message];
}