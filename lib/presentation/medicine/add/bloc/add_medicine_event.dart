import 'package:equatable/equatable.dart';

abstract class AddMedicineEvent extends Equatable {
  const AddMedicineEvent();

  @override
  List<Object?> get props => [];
}

class AddMedicineNameChanged extends AddMedicineEvent {
  final String name;
  const AddMedicineNameChanged(this.name);
  @override
  List<Object?> get props => [name];
}

class AddMedicineDescriptionChanged extends AddMedicineEvent {
  final String description;
  const AddMedicineDescriptionChanged(this.description);
  @override
  List<Object?> get props => [description];
}

class AddMedicineTypeChanged extends AddMedicineEvent {
  final String type;
  const AddMedicineTypeChanged(this.type);
  @override
  List<Object?> get props => [type];
}

class AddMedicineStrengthChanged extends AddMedicineEvent {
  final String strength;
  const AddMedicineStrengthChanged(this.strength);
  @override
  List<Object?> get props => [strength];
}

class AddMedicineStartDateChanged extends AddMedicineEvent {
  final DateTime date;
  const AddMedicineStartDateChanged(this.date);
  @override
  List<Object?> get props => [date];
}

class AddMedicineEndDateChanged extends AddMedicineEvent {
  final DateTime? date;
  const AddMedicineEndDateChanged(this.date);
  @override
  List<Object?> get props => [date];
}

class AddMedicineDoseAdded extends AddMedicineEvent {
  final Map<String, dynamic> dose;
  const AddMedicineDoseAdded(this.dose);
  @override
  List<Object?> get props => [dose];
}

class AddMedicineRemoveDose extends AddMedicineEvent {
  final int index;
  const AddMedicineRemoveDose(this.index);
  @override
  List<Object?> get props => [index];
}

class AddMedicineDosesChanged extends AddMedicineEvent {
  final List<Map<String, dynamic>> doses;
  const AddMedicineDosesChanged({required this.doses});
  @override
  List<Object?> get props => [doses];
}

class AddMedicineStepChanged extends AddMedicineEvent {
  final int step;
  const AddMedicineStepChanged({required this.step});
  @override
  List<Object?> get props => [step];
}

class AddMedicineSubmitted extends AddMedicineEvent {
  const AddMedicineSubmitted();
}