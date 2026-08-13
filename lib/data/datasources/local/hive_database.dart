import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:medicine_reminder/core/constants/app_constants.dart';
import 'package:medicine_reminder/data/models/medicine_model.dart';
import 'package:medicine_reminder/data/models/dose_model.dart';
import 'package:medicine_reminder/data/models/dose_occurrence_model.dart';
import 'package:medicine_reminder/data/models/settings_model.dart';
import 'package:medicine_reminder/data/datasources/local/hive_adapters.dart';

class HiveDatabase {
  late Box<MedicineModel> medicineBox;
  late Box<DoseOccurrenceModel> doseOccurrenceBox;
  late Box<SettingsModel> settingsBox;

  Future<void> init() async {
    // Register adapters
    await HiveAdapters.registerAdapters();
    
    // Open boxes
    medicineBox = await Hive.openBox<MedicineModel>(AppConstants.medicineBox);
    doseOccurrenceBox = await Hive.openBox<DoseOccurrenceModel>(
      AppConstants.doseOccurrenceBox,
    );
    settingsBox = await Hive.openBox<SettingsModel>(AppConstants.settingsBox);
  }

  // Medicine CRUD
  Future<void> saveMedicine(MedicineModel medicine) async {
    await medicineBox.put(medicine.id, medicine);
  }

  Future<void> saveMedicines(List<MedicineModel> medicines) async {
    for (var medicine in medicines) {
      await medicineBox.put(medicine.id, medicine);
    }
  }

  MedicineModel? getMedicine(String id) {
    return medicineBox.get(id);
  }

  List<MedicineModel> getAllMedicines() {
    return medicineBox.values.toList();
  }

  List<MedicineModel> getActiveMedicines() {
    return medicineBox.values.where((m) => m.isActive).toList();
  }

  Future<void> deleteMedicine(String id) async {
    await medicineBox.delete(id);
  }

  Future<void> deleteAllMedicines() async {
    await medicineBox.clear();
  }

  // Dose Occurrence CRUD
  Future<void> saveDoseOccurrence(DoseOccurrenceModel occurrence) async {
    await doseOccurrenceBox.put(occurrence.id, occurrence);
  }

  Future<void> saveDoseOccurrences(List<DoseOccurrenceModel> occurrences) async {
    for (var occurrence in occurrences) {
      await doseOccurrenceBox.put(occurrence.id, occurrence);
    }
  }

  DoseOccurrenceModel? getDoseOccurrence(String id) {
    return doseOccurrenceBox.get(id);
  }

  List<DoseOccurrenceModel> getAllDoseOccurrences() {
    return doseOccurrenceBox.values.toList();
  }

  List<DoseOccurrenceModel> getDoseOccurrencesByMedicine(String medicineId) {
    return doseOccurrenceBox.values
        .where((o) => o.medicineId == medicineId)
        .toList();
  }

  List<DoseOccurrenceModel> getDoseOccurrencesByDate(DateTime date) {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59);
    return doseOccurrenceBox.values
        .where((o) =>
            o.scheduledAt.isAfter(startOfDay) &&
            o.scheduledAt.isBefore(endOfDay))
        .toList();
  }

  List<DoseOccurrenceModel> getTodaysDoseOccurrences() {
    final now = DateTime.now();
    return getDoseOccurrencesByDate(now);
  }

  Future<void> deleteDoseOccurrence(String id) async {
    await doseOccurrenceBox.delete(id);
  }

  Future<void> deleteDoseOccurrencesByMedicine(String medicineId) async {
    final occurrences = getDoseOccurrencesByMedicine(medicineId);
    for (var occurrence in occurrences) {
      await doseOccurrenceBox.delete(occurrence.id);
    }
  }

  Future<void> deleteAllDoseOccurrences() async {
    await doseOccurrenceBox.clear();
  }

  // Settings
  Future<void> saveSettings(SettingsModel settings) async {
    await settingsBox.put(settings.id, settings);
  }

  SettingsModel? getSettings(String id) {
    return settingsBox.get(id);
  }

  SettingsModel? getDefaultSettings() {
    return settingsBox.values.isNotEmpty ? settingsBox.values.first : null;
  }

  Future<void> deleteSettings(String id) async {
    await settingsBox.delete(id);
  }

  Future<void> deleteAllSettings() async {
    await settingsBox.clear();
  }

  // Utility methods
  Future<void> clearAllData() async {
    await medicineBox.clear();
    await doseOccurrenceBox.clear();
    await settingsBox.clear();
  }

  bool get hasData {
    return medicineBox.isNotEmpty || doseOccurrenceBox.isNotEmpty;
  }

  int get medicineCount => medicineBox.length;
  int get occurrenceCount => doseOccurrenceBox.length;
}