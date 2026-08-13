import 'package:medicine_reminder/domain/repositories/medicine_repository.dart';

class PauseMedicineUseCase {
  final MedicineRepository repository;

  PauseMedicineUseCase(this.repository);

  Future<void> call(String id) async {
    await repository.pauseMedicine(id);
  }
}