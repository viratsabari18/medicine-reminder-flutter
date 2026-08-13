import 'package:medicine_reminder/domain/entities/medicine.dart';
import 'package:medicine_reminder/domain/repositories/medicine_repository.dart';

class GetMedicineUseCase {
  final MedicineRepository repository;

  GetMedicineUseCase(this.repository);

  Future<Medicine?> call(String id) async {
    return await repository.getMedicine(id);
  }
}