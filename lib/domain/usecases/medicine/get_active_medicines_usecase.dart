import 'package:medicine_reminder/domain/entities/medicine.dart';
import 'package:medicine_reminder/domain/repositories/medicine_repository.dart';

class GetActiveMedicinesUseCase {
  final MedicineRepository repository;

  GetActiveMedicinesUseCase(this.repository);

  Future<List<Medicine>> call() async {
    return await repository.getActiveMedicines();
  }
}