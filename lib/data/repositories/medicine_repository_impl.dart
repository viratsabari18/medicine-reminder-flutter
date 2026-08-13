import 'package:medicine_reminder/data/datasources/local/hive_database.dart';
import 'package:medicine_reminder/data/models/dose_model.dart';
import 'package:medicine_reminder/data/models/medicine_model.dart';
import 'package:medicine_reminder/domain/entities/dose.dart';
import 'package:medicine_reminder/domain/entities/medicine.dart';
import 'package:medicine_reminder/domain/repositories/medicine_repository.dart';

class MedicineRepositoryImpl implements MedicineRepository {
  final HiveDatabase database;

  MedicineRepositoryImpl(this.database);

  // ---------------------------------------------------------------------------
  // ADD MEDICINE
  // ---------------------------------------------------------------------------

  @override
  Future<void> addMedicine(Medicine medicine) async {
    final model = _toModel(medicine);
    await database.saveMedicine(model);
  }

  // ---------------------------------------------------------------------------
  // UPDATE MEDICINE
  // ---------------------------------------------------------------------------

  @override
  Future<void> updateMedicine(Medicine medicine) async {
    final model = _toModel(medicine);
    await database.saveMedicine(model);
  }

  // ---------------------------------------------------------------------------
  // DELETE MEDICINE
  // ---------------------------------------------------------------------------

  @override
  Future<void> deleteMedicine(String id) async {
    await database.deleteMedicine(id);
  }

  // ---------------------------------------------------------------------------
  // DELETE MEDICINE WITH OCCURRENCES
  // ---------------------------------------------------------------------------

  @override
  Future<void> deleteMedicineWithOccurrences(String id) async {
    await database.deleteDoseOccurrencesByMedicine(id);
    await database.deleteMedicine(id);
  }

  // ---------------------------------------------------------------------------
  // GET MEDICINE
  // ---------------------------------------------------------------------------

  @override
  Future<Medicine?> getMedicine(String id) async {
    final model = database.getMedicine(id);

    if (model == null) {
      return null;
    }

    return _toEntity(model);
  }

  // ---------------------------------------------------------------------------
  // GET ALL MEDICINES
  // ---------------------------------------------------------------------------

  @override
  Future<List<Medicine>> getAllMedicines() async {
    final models = database.getAllMedicines();

    return models
        .map((model) => _toEntity(model))
        .toList();
  }

  // ---------------------------------------------------------------------------
  // GET ACTIVE MEDICINES
  // ---------------------------------------------------------------------------

  @override
  Future<List<Medicine>> getActiveMedicines() async {
    final models = database.getActiveMedicines();

    return models
        .map((model) => _toEntity(model))
        .toList();
  }

  // ---------------------------------------------------------------------------
  // PAUSE MEDICINE
  // ---------------------------------------------------------------------------

  @override
  Future<void> pauseMedicine(String id) async {
    final model = database.getMedicine(id);

    if (model != null) {
      final updated = model.copyWith(
        isActive: false,
        updatedAt: DateTime.now(),
      );

      await database.saveMedicine(updated);
    }
  }

  // ---------------------------------------------------------------------------
  // RESUME MEDICINE
  // ---------------------------------------------------------------------------

  @override
  Future<void> resumeMedicine(String id) async {
    final model = database.getMedicine(id);

    if (model != null) {
      final updated = model.copyWith(
        isActive: true,
        updatedAt: DateTime.now(),
      );

      await database.saveMedicine(updated);
    }
  }

  // ---------------------------------------------------------------------------
  // SEARCH MEDICINES
  // ---------------------------------------------------------------------------

  @override
  Future<List<Medicine>> searchMedicines(String query) async {
    final allMedicines = await getAllMedicines();

    final lowerQuery = query.trim().toLowerCase();

    if (lowerQuery.isEmpty) {
      return allMedicines;
    }

    return allMedicines.where((medicine) {
      return medicine.name.toLowerCase().contains(lowerQuery) ||
          medicine.description.toLowerCase().contains(lowerQuery) ||
          medicine.type.toLowerCase().contains(lowerQuery) ||
          medicine.strength.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  // ---------------------------------------------------------------------------
  // HAS ACTIVE MEDICINES
  // ---------------------------------------------------------------------------

  @override
  Future<bool> hasActiveMedicines() async {
    final activeMedicines = await getActiveMedicines();

    return activeMedicines.isNotEmpty;
  }

  // ===========================================================================
  // MODEL -> ENTITY
  // ===========================================================================

  Medicine _toEntity(MedicineModel model) {
    return Medicine(
      id: model.id,
      name: model.name,
      description: model.description,
      type: model.type,
      strength: model.strength,
      startDate: model.startDate,
      endDate: model.endDate,
      doses: model.doses
          .map((dose) => _doseToEntity(dose))
          .toList(),
      isActive: model.isActive,
      isOngoing: model.isOngoing,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }

  // ===========================================================================
  // ENTITY -> MODEL
  // ===========================================================================

  MedicineModel _toModel(Medicine medicine) {
    return MedicineModel(
      id: medicine.id,
      name: medicine.name,
      description: medicine.description,
      type: medicine.type,
      strength: medicine.strength,
      startDate: medicine.startDate,
      endDate: medicine.endDate,
      doses: medicine.doses
          .map((dose) => _doseToModel(dose))
          .toList(),
      isActive: medicine.isActive,
      isOngoing: medicine.isOngoing,
      createdAt: medicine.createdAt,
      updatedAt: medicine.updatedAt,
    );
  }

  // ===========================================================================
  // DOSE MODEL -> DOSE ENTITY
  // ===========================================================================

  Dose _doseToEntity(DoseModel model) {
    return Dose(
      id: model.id,
      time: model.time,
      quantity: model.quantity,
      unit: model.unit,
      foodInstruction: model.foodInstruction,
    );
  }

  // ===========================================================================
  // DOSE ENTITY -> DOSE MODEL
  // ===========================================================================

  DoseModel _doseToModel(Dose dose) {
    return DoseModel(
      id: dose.id,
      time: dose.time,
      quantity: dose.quantity,
      unit: dose.unit,
      foodInstruction: dose.foodInstruction,
    );
  }
}