import 'package:medicine_reminder/domain/entities/dose.dart';
import 'package:medicine_reminder/domain/enums/occurrence_status.dart';

class DoseOccurrence {
  final String id;
  final String medicineId;
  final String doseId;
  final DateTime scheduledAt;
  final Dose dose;
  final String foodInstruction;
  final OccurrenceStatus status;
  final DateTime? actionAt;
  final DateTime? snoozedUntil;
  final DateTime createdAt;
  final String medicineName;
  final String medicineStrength;

  DoseOccurrence({
    required this.id,
    required this.medicineId,
    required this.doseId,
    required this.scheduledAt,
    required this.dose,
    required this.foodInstruction,
    required this.status,
    this.actionAt,
    this.snoozedUntil,
    required this.createdAt,
    required this.medicineName,
    required this.medicineStrength,
  });

  DoseOccurrence copyWith({
    String? id,
    String? medicineId,
    String? doseId,
    DateTime? scheduledAt,
    Dose? dose,
    String? foodInstruction,
    OccurrenceStatus? status,
    DateTime? actionAt,
    DateTime? snoozedUntil,
    DateTime? createdAt,
    String? medicineName,
    String? medicineStrength,
  }) {
    return DoseOccurrence(
      id: id ?? this.id,
      medicineId: medicineId ?? this.medicineId,
      doseId: doseId ?? this.doseId,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      dose: dose ?? this.dose,
      foodInstruction: foodInstruction ?? this.foodInstruction,
      status: status ?? this.status,
      actionAt: actionAt ?? this.actionAt,
      snoozedUntil: snoozedUntil ?? this.snoozedUntil,
      createdAt: createdAt ?? this.createdAt,
      medicineName: medicineName ?? this.medicineName,
      medicineStrength: medicineStrength ?? this.medicineStrength,
    );
  }

  bool get isPending => status == OccurrenceStatus.pending;
  bool get isTaken => status == OccurrenceStatus.taken;
  bool get isSkipped => status == OccurrenceStatus.skipped;
  bool get isMissed => status == OccurrenceStatus.missed;
  bool get isSnoozed => status == OccurrenceStatus.snoozed;
  bool get isCompleted => isTaken || isSkipped || isMissed;

  bool get canTake => isPending || isSnoozed;
  bool get canSkip => isPending || isSnoozed;
  bool get canSnooze => isPending || isSnoozed;

  String get displayTime {
    final hour = scheduledAt.hour;
    final minute = scheduledAt.minute;
    final ampm = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : hour == 0 ? 12 : hour;
    return '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $ampm';
  }

  bool get isOverdue {
    if (!isPending && !isSnoozed) return false;
    final checkTime = snoozedUntil ?? scheduledAt;
    return checkTime.isBefore(DateTime.now());
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DoseOccurrence &&
        other.id == id &&
        other.medicineId == medicineId &&
        other.doseId == doseId &&
        other.scheduledAt == scheduledAt &&
        other.dose == dose &&
        other.foodInstruction == foodInstruction &&
        other.status == status &&
        other.actionAt == actionAt &&
        other.snoozedUntil == snoozedUntil;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        medicineId.hashCode ^
        doseId.hashCode ^
        scheduledAt.hashCode ^
        dose.hashCode ^
        foodInstruction.hashCode ^
        status.hashCode ^
        actionAt.hashCode ^
        snoozedUntil.hashCode;
  }
}


