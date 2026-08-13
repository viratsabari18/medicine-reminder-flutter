import 'package:medicine_reminder/domain/repositories/medicine_repository.dart';

class ResumeMedicineUseCase {
  final MedicineRepository repository;

  ResumeMedicineUseCase(this.repository);

  Future<void> call(String id) async {
    await repository.resumeMedicine(id);
  }
}