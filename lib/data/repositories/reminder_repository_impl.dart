import 'package:medicine_reminder/data/datasources/local/hive_database.dart';
import 'package:medicine_reminder/data/models/dose_model.dart';
import 'package:medicine_reminder/data/models/dose_occurrence_model.dart';
import 'package:medicine_reminder/domain/entities/dose.dart';
import 'package:medicine_reminder/domain/entities/dose_occurrence.dart';
import 'package:medicine_reminder/domain/enums/occurrence_status.dart';
import 'package:medicine_reminder/domain/repositories/reminder_repository.dart';

class ReminderRepositoryImpl implements ReminderRepository {
  final HiveDatabase database;

  ReminderRepositoryImpl(this.database);

  // ===========================================================================
  // SAVE OCCURRENCE
  // ===========================================================================

  @override
  Future<void> saveOccurrence(DoseOccurrence occurrence) async {
    final model = _toModel(occurrence);

    await database.saveDoseOccurrence(model);
  }

  // ===========================================================================
  // SAVE MULTIPLE OCCURRENCES
  // ===========================================================================

  @override
  Future<void> saveOccurrences(
    List<DoseOccurrence> occurrences,
  ) async {
    for (final occurrence in occurrences) {
      final model = _toModel(occurrence);

      await database.saveDoseOccurrence(model);
    }
  }

  // ===========================================================================
  // GET OCCURRENCE
  // ===========================================================================

  @override
  Future<DoseOccurrence?> getOccurrence(String id) async {
    final model = database.getDoseOccurrence(id);

    if (model == null) {
      return null;
    }

    return _toEntity(model);
  }

  // ===========================================================================
  // GET ALL OCCURRENCES
  // ===========================================================================

  @override
  Future<List<DoseOccurrence>> getAllOccurrences() async {
    final models = database.getAllDoseOccurrences();

    return models
        .map((model) => _toEntity(model))
        .toList();
  }

  // ===========================================================================
  // GET OCCURRENCES BY MEDICINE
  // ===========================================================================

  @override
  Future<List<DoseOccurrence>> getOccurrencesByMedicine(
    String medicineId,
  ) async {
    final models = database.getDoseOccurrencesByMedicine(
      medicineId,
    );

    return models
        .map((model) => _toEntity(model))
        .toList();
  }

  // ===========================================================================
  // GET OCCURRENCES BY DATE
  // ===========================================================================

  @override
  Future<List<DoseOccurrence>> getOccurrencesByDate(
    DateTime date,
  ) async {
    final models = database.getDoseOccurrencesByDate(date);

    return models
        .map((model) => _toEntity(model))
        .toList();
  }

  // ===========================================================================
  // GET TODAY'S OCCURRENCES
  // ===========================================================================

  @override
  Future<List<DoseOccurrence>> getTodaysOccurrences() async {
    final models = database.getTodaysDoseOccurrences();

    return models
        .map((model) => _toEntity(model))
        .toList();
  }

  // ===========================================================================
  // GET OCCURRENCES BY STATUS
  // ===========================================================================

  @override
  Future<List<DoseOccurrence>> getOccurrencesByStatus(
    OccurrenceStatus status,
  ) async {
    final allOccurrences = await getAllOccurrences();

    return allOccurrences
        .where((occurrence) => occurrence.status == status)
        .toList();
  }

  // ===========================================================================
  // UPDATE OCCURRENCE STATUS
  // ===========================================================================

  @override
  Future<void> updateOccurrenceStatus(
    String id,
    OccurrenceStatus status, {
    DateTime? actionAt,
    DateTime? snoozedUntil,
  }) async {
    final model = database.getDoseOccurrence(id);

    if (model == null) {
      return;
    }

    final updated = model.copyWith(
      status: status,
      actionAt: actionAt ?? model.actionAt,
      snoozedUntil: snoozedUntil ?? model.snoozedUntil,
    );

    await database.saveDoseOccurrence(updated);
  }

  // ===========================================================================
  // TAKE MEDICINE
  // ===========================================================================

  @override
  Future<void> takeMedicine(String id) async {
    await updateOccurrenceStatus(
      id,
      OccurrenceStatus.taken,
      actionAt: DateTime.now(),
    );
  }

  // ===========================================================================
  // SKIP MEDICINE
  // ===========================================================================

  @override
  Future<void> skipMedicine(String id) async {
    await updateOccurrenceStatus(
      id,
      OccurrenceStatus.skipped,
      actionAt: DateTime.now(),
    );
  }

  // ===========================================================================
  // SNOOZE MEDICINE
  // ===========================================================================

  @override
  Future<void> snoozeMedicine(
    String id,
    Duration snoozeDuration,
  ) async {
    final now = DateTime.now();

    final snoozedUntil = now.add(snoozeDuration);

    await updateOccurrenceStatus(
      id,
      OccurrenceStatus.snoozed,
      actionAt: now,
      snoozedUntil: snoozedUntil,
    );
  }

  // ===========================================================================
  // MARK AS MISSED
  // ===========================================================================

  @override
  Future<void> markAsMissed(String id) async {
    await updateOccurrenceStatus(
      id,
      OccurrenceStatus.missed,
      actionAt: DateTime.now(),
    );
  }

  // ===========================================================================
  // GET PENDING OCCURRENCES
  // ===========================================================================

  @override
  Future<List<DoseOccurrence>> getPendingOccurrences() async {
    final allOccurrences = await getAllOccurrences();

    final now = DateTime.now();

    return allOccurrences.where((occurrence) {
      if (occurrence.status != OccurrenceStatus.pending) {
        return false;
      }

      return occurrence.scheduledAt.isBefore(now);
    }).toList();
  }

  // ===========================================================================
  // GET SNOOZED OCCURRENCES
  // ===========================================================================

  @override
  Future<List<DoseOccurrence>> getSnoozedOccurrences() async {
    final allOccurrences = await getAllOccurrences();

    final now = DateTime.now();

    return allOccurrences.where((occurrence) {
      if (occurrence.status != OccurrenceStatus.snoozed) {
        return false;
      }

      if (occurrence.snoozedUntil == null) {
        return false;
      }

      return occurrence.snoozedUntil!.isAfter(now);
    }).toList();
  }

  // ===========================================================================
  // GET UPCOMING OCCURRENCES
  // ===========================================================================

  @override
  Future<List<DoseOccurrence>> getUpcomingOccurrences({
    int limit = 10,
  }) async {
    final allOccurrences = await getAllOccurrences();

    final now = DateTime.now();

    final upcoming = allOccurrences.where((occurrence) {
      return occurrence.scheduledAt.isAfter(now) &&
          occurrence.status == OccurrenceStatus.pending;
    }).toList();

    upcoming.sort(
      (a, b) => a.scheduledAt.compareTo(b.scheduledAt),
    );

    return upcoming.take(limit).toList();
  }

  // ===========================================================================
  // DELETE OCCURRENCE
  // ===========================================================================

  @override
  Future<void> deleteOccurrence(String id) async {
    await database.deleteDoseOccurrence(id);
  }

  // ===========================================================================
  // DELETE OCCURRENCES BY MEDICINE
  // ===========================================================================

  @override
  Future<void> deleteOccurrencesByMedicine(
    String medicineId,
  ) async {
    await database.deleteDoseOccurrencesByMedicine(
      medicineId,
    );
  }

  // ===========================================================================
  // GET OCCURRENCE COUNT BY STATUS
  // ===========================================================================

  @override
  Future<int> getOccurrenceCountByStatus(
    OccurrenceStatus status, {
    DateTime? date,
  }) async {
    final List<DoseOccurrence> occurrences;

    if (date != null) {
      occurrences = await getOccurrencesByDate(date);
    } else {
      occurrences = await getAllOccurrences();
    }

    return occurrences
        .where((occurrence) => occurrence.status == status)
        .length;
  }

  // ===========================================================================
  // GET STATUS STATISTICS
  // ===========================================================================

  @override
  Future<Map<OccurrenceStatus, int>> getStatusStatistics({
    DateTime? date,
  }) async {
    final List<DoseOccurrence> occurrences;

    if (date != null) {
      occurrences = await getOccurrencesByDate(date);
    } else {
      occurrences = await getAllOccurrences();
    }

    final Map<OccurrenceStatus, int> statistics = {};

    for (final status in OccurrenceStatus.values) {
      statistics[status] = occurrences
          .where((occurrence) => occurrence.status == status)
          .length;
    }

    return statistics;
  }

  // ===========================================================================
  // MODEL -> ENTITY
  // ===========================================================================

  DoseOccurrence _toEntity(
    DoseOccurrenceModel model,
  ) {
    return DoseOccurrence(
      id: model.id,
      medicineId: model.medicineId,
      doseId: model.doseId,
      scheduledAt: model.scheduledAt,

      // IMPORTANT:
      // Dose is a separate entity.
      dose: Dose(
        id: model.dose.id,
        time: model.dose.time,
        quantity: model.dose.quantity,
        unit: model.dose.unit,
        foodInstruction: model.dose.foodInstruction,
      ),

      foodInstruction: model.foodInstruction,
      status: model.status,
      actionAt: model.actionAt,
      snoozedUntil: model.snoozedUntil,
      createdAt: model.createdAt,
      medicineName: model.medicineName,
      medicineStrength: model.medicineStrength,
    );
  }

  // ===========================================================================
  // ENTITY -> MODEL
  // ===========================================================================

  DoseOccurrenceModel _toModel(
    DoseOccurrence occurrence,
  ) {
    return DoseOccurrenceModel(
      id: occurrence.id,
      medicineId: occurrence.medicineId,
      doseId: occurrence.doseId,
      scheduledAt: occurrence.scheduledAt,

      dose: _doseToModel(
        occurrence.dose,
      ),

      foodInstruction: occurrence.foodInstruction,
      status: occurrence.status,
      actionAt: occurrence.actionAt,
      snoozedUntil: occurrence.snoozedUntil,
      createdAt: occurrence.createdAt,
      medicineName: occurrence.medicineName,
      medicineStrength: occurrence.medicineStrength,
    );
  }

  // ===========================================================================
  // DOSE MODEL -> DOSE ENTITY
  // ===========================================================================


  // ===========================================================================
  // DOSE ENTITY -> DOSE MODEL
  // ===========================================================================

  DoseModel _doseToModel(
    Dose dose,
  ) {
    return DoseModel(
      id: dose.id,
      time: dose.time,
      quantity: dose.quantity,
      unit: dose.unit,
      foodInstruction: dose.foodInstruction,
    );
  }
}