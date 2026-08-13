import 'package:medicine_reminder/domain/entities/medicine.dart';
import 'package:medicine_reminder/domain/repositories/medicine_repository.dart';

class AddMedicineUseCase {
  final MedicineRepository repository;

  AddMedicineUseCase(this.repository);

  Future<void> call(Medicine medicine) async {
    await repository.addMedicine(medicine);
  }
}