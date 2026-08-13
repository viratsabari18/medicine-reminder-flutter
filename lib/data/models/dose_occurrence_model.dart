import 'package:hive/hive.dart';
import 'package:medicine_reminder/data/models/dose_model.dart';
import 'package:medicine_reminder/domain/enums/occurrence_status.dart';

part 'dose_occurrence_model.g.dart';

@HiveType(typeId: 2)
class DoseOccurrenceModel extends HiveObject {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String medicineId;
  
  @HiveField(2)
  final String doseId;
  
  @HiveField(3)
  final DateTime scheduledAt;
  
  @HiveField(4)
  final DoseModel dose;
  
  @HiveField(5)
  final String foodInstruction;
  
  @HiveField(6)
  final OccurrenceStatus status;
  
  @HiveField(7)
  final DateTime? actionAt;
  
  @HiveField(8)
  final DateTime? snoozedUntil;
  
  @HiveField(9)
  final DateTime createdAt;
  
  @HiveField(10)
  final String medicineName;
  
  @HiveField(11)
  final String medicineStrength;

  DoseOccurrenceModel({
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

  DoseOccurrenceModel copyWith({
    String? id,
    String? medicineId,
    String? doseId,
    DateTime? scheduledAt,
    DoseModel? dose,
    String? foodInstruction,
    OccurrenceStatus? status,
    DateTime? actionAt,
    DateTime? snoozedUntil,
    DateTime? createdAt,
    String? medicineName,
    String? medicineStrength,
  }) {
    return DoseOccurrenceModel(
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
}