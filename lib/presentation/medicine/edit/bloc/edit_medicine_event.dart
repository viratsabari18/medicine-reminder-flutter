import 'package:equatable/equatable.dart';

abstract class EditMedicineEvent extends Equatable {
  const EditMedicineEvent();

  @override
  List<Object?> get props => [];
}

class LoadMedicineForEdit extends EditMedicineEvent {
  final String medicineId;
  const LoadMedicineForEdit(this.medicineId);
  @override
  List<Object?> get props => [medicineId];
}

class EditMedicineNameChanged extends EditMedicineEvent {
  final String name;
  const EditMedicineNameChanged(this.name);
  @override
  List<Object?> get props => [name];
}

class EditMedicineDescriptionChanged extends EditMedicineEvent {
  final String description;
  const EditMedicineDescriptionChanged(this.description);
  @override
  List<Object?> get props => [description];
}

class EditMedicineStrengthChanged extends EditMedicineEvent {
  final String strength;
  const EditMedicineStrengthChanged(this.strength);
  @override
  List<Object?> get props => [strength];
}

class EditMedicineStartDateChanged extends EditMedicineEvent {
  final DateTime date;
  const EditMedicineStartDateChanged(this.date);
  @override
  List<Object?> get props => [date];
}

class EditMedicineEndDateChanged extends EditMedicineEvent {
  final DateTime? date;
  const EditMedicineEndDateChanged(this.date);
  @override
  List<Object?> get props => [date];
}

class UpdateMedicineSubmitted extends EditMedicineEvent {
  const UpdateMedicineSubmitted();
}