import 'package:medicine_reminder/domain/entities/medicine.dart';

abstract class MedicineRepository {
  Future<void> addMedicine(Medicine medicine);
  Future<void> updateMedicine(Medicine medicine);
  Future<void> deleteMedicine(String id);
  Future<void> deleteMedicineWithOccurrences(String id);
  Future<Medicine?> getMedicine(String id);
  Future<List<Medicine>> getAllMedicines();
  Future<List<Medicine>> getActiveMedicines();
  Future<void> pauseMedicine(String id);
  Future<void> resumeMedicine(String id);
  Future<List<Medicine>> searchMedicines(String query);
  Future<bool> hasActiveMedicines();
}