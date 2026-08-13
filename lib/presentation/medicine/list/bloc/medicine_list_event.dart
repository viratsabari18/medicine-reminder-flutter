import 'package:equatable/equatable.dart';

abstract class MedicineListEvent extends Equatable {
  const MedicineListEvent();

  @override
  List<Object?> get props => [];
}

class LoadMedicines extends MedicineListEvent {
  const LoadMedicines();
}

class LoadActiveMedicines extends MedicineListEvent {
  const LoadActiveMedicines();
}

class DeleteMedicine extends MedicineListEvent {
  final String id;
  const DeleteMedicine(this.id);
  @override
  List<Object?> get props => [id];
}

class PauseMedicine extends MedicineListEvent {
  final String id;
  const PauseMedicine(this.id);
  @override
  List<Object?> get props => [id];
}

class ResumeMedicine extends MedicineListEvent {
  final String id;
  const ResumeMedicine(this.id);
  @override
  List<Object?> get props => [id];
}

class SearchMedicines extends MedicineListEvent {
  final String query;
  const SearchMedicines(this.query);
  @override
  List<Object?> get props => [query];
}