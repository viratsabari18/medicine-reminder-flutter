import 'package:medicine_reminder/domain/entities/medicine.dart';
import 'package:medicine_reminder/domain/repositories/medicine_repository.dart';

class SearchMedicinesUseCase {
  final MedicineRepository repository;

  SearchMedicinesUseCase(this.repository);

  Future<List<Medicine>> call(String query) async {
    if (query.isEmpty) {
      return await repository.getAllMedicines();
    }
    return await repository.searchMedicines(query);
  }
}