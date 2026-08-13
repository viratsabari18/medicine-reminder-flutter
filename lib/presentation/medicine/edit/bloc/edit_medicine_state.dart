import 'package:equatable/equatable.dart';
import 'package:medicine_reminder/domain/entities/medicine.dart';

abstract class EditMedicineState extends Equatable {
  const EditMedicineState();

  @override
  List<Object?> get props => [];
}

class EditMedicineInitial extends EditMedicineState {
  const EditMedicineInitial();
}

class EditMedicineLoading extends EditMedicineState {
  const EditMedicineLoading();
}

class EditMedicineLoaded extends EditMedicineState {
  final Medicine medicine;
  const EditMedicineLoaded({required this.medicine});
  @override
  List<Object?> get props => [medicine];
}

class EditMedicineSuccess extends EditMedicineState {
  const EditMedicineSuccess();
}

class EditMedicineError extends EditMedicineState {
  final String message;
  const EditMedicineError({required this.message});
  @override
  List<Object?> get props => [message];
}