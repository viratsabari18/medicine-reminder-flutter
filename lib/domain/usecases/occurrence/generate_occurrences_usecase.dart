import 'package:medicine_reminder/domain/entities/dose.dart';
import 'package:medicine_reminder/domain/entities/medicine.dart';
import 'package:medicine_reminder/domain/entities/dose_occurrence.dart';
import 'package:medicine_reminder/domain/enums/occurrence_status.dart';
import 'package:medicine_reminder/domain/repositories/medicine_repository.dart';
import 'package:medicine_reminder/domain/repositories/reminder_repository.dart';
import 'package:uuid/uuid.dart';

class GenerateOccurrencesUseCase {
  final MedicineRepository medicineRepository;
  final ReminderRepository reminderRepository;

  GenerateOccurrencesUseCase(
    this.medicineRepository,
    this.reminderRepository,
  );

  Future<void> call(Medicine medicine) async {
    // Check if occurrences already exist for this medicine
    final existing = await reminderRepository.getOccurrencesByMedicine(medicine.id);
    if (existing.isNotEmpty) return;

    // Get date range
    final startDate = medicine.startDate;
    final endDate = medicine.endDate ?? DateTime.now().add(const Duration(days: 365));
    
    // Generate occurrences for each day in the range
    final occurrences = <DoseOccurrence>[];
    var currentDate = DateTime(startDate.year, startDate.month, startDate.day);
    final endDateOnly = DateTime(endDate.year, endDate.month, endDate.day);

    while (currentDate.isBefore(endDateOnly) || currentDate.isAtSameMomentAs(endDateOnly)) {
      for (var dose in medicine.doses) {
        final timeParts = dose.time.split(':');
        final hour = int.parse(timeParts[0]);
        final minute = int.parse(timeParts[1]);
        
        final scheduledAt = DateTime(
          currentDate.year,
          currentDate.month,
          currentDate.day,
          hour,
          minute,
        );

        // Only create occurrences that are in the future or today
        if (scheduledAt.isAfter(DateTime.now().subtract(const Duration(minutes: 1)))) {
          occurrences.add(
            DoseOccurrence(
              id: const Uuid().v4(),
              medicineId: medicine.id,
              doseId: dose.id,
              scheduledAt: scheduledAt,
              dose: Dose(
                id: dose.id,
                time: dose.time,
                quantity: dose.quantity,
                unit: dose.unit,
                foodInstruction: dose.foodInstruction,
              ),
              foodInstruction: dose.foodInstruction,
              status: OccurrenceStatus.pending,
              actionAt: null,
              snoozedUntil: null,
              createdAt: DateTime.now(),
              medicineName: medicine.name,
              medicineStrength: medicine.strength,
            ),
          );
        }
      }
      currentDate = currentDate.add(const Duration(days: 1));
    }

    // Save all occurrences
    if (occurrences.isNotEmpty) {
      await reminderRepository.saveOccurrences(occurrences);
    }
  }

  // Generate occurrences for a specific date range
  Future<List<DoseOccurrence>> generateForDateRange(
    Medicine medicine,
    DateTime start,
    DateTime end,
  ) async {
    final occurrences = <DoseOccurrence>[];
    var currentDate = DateTime(start.year, start.month, start.day);
    final endDateOnly = DateTime(end.year, end.month, end.day);

    while (currentDate.isBefore(endDateOnly) || currentDate.isAtSameMomentAs(endDateOnly)) {
      for (var dose in medicine.doses) {
        final timeParts = dose.time.split(':');
        final hour = int.parse(timeParts[0]);
        final minute = int.parse(timeParts[1]);
        
        final scheduledAt = DateTime(
          currentDate.year,
          currentDate.month,
          currentDate.day,
          hour,
          minute,
        );

        occurrences.add(
          DoseOccurrence(
            id: const Uuid().v4(),
            medicineId: medicine.id,
            doseId: dose.id,
            scheduledAt: scheduledAt,
            dose: Dose(
              id: dose.id,
              time: dose.time,
              quantity: dose.quantity,
              unit: dose.unit,
              foodInstruction: dose.foodInstruction,
            ),
            foodInstruction: dose.foodInstruction,
            status: OccurrenceStatus.pending,
            actionAt: null,
            snoozedUntil: null,
            createdAt: DateTime.now(),
            medicineName: medicine.name,
            medicineStrength: medicine.strength,
          ),
        );
      }
      currentDate = currentDate.add(const Duration(days: 1));
    }

    return occurrences;
  }

  // Get total occurrence count for a medicine
  int getTotalOccurrences(Medicine medicine) {
    final endDate = medicine.endDate ?? DateTime.now().add(const Duration(days: 365));
    final days = endDate.difference(medicine.startDate).inDays + 1;
    return days * medicine.doses.length;
  }
}