import 'package:medicine_reminder/domain/entities/medicine.dart';
import 'package:medicine_reminder/domain/repositories/medicine_repository.dart';

class GetAllMedicinesUseCase {
  final MedicineRepository repository;

  GetAllMedicinesUseCase(this.repository);

  Future<List<Medicine>> call() async {
    return await repository.getAllMedicines();
  }
}