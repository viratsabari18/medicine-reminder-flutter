import 'package:equatable/equatable.dart';
import 'package:medicine_reminder/domain/entities/medicine.dart';

abstract class MedicineListState extends Equatable {
  const MedicineListState();

  @override
  List<Object?> get props => [];
}

class MedicineListInitial extends MedicineListState {
  const MedicineListInitial();
}

class MedicineListLoading extends MedicineListState {
  const MedicineListLoading();
}

class MedicineListLoaded extends MedicineListState {
  final List<Medicine> medicines;
  const MedicineListLoaded({required this.medicines});
  @override
  List<Object?> get props => [medicines];
}

class MedicineListError extends MedicineListState {
  final String message;
  const MedicineListError({required this.message});
  @override
  List<Object?> get props => [message];
}