import 'package:hive/hive.dart';
import 'package:medicine_reminder/data/models/dose_model.dart';

part 'medicine_model.g.dart';

@HiveType(typeId: 0)
class MedicineModel extends HiveObject {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String name;
  
  @HiveField(2)
  final String description;
  
  @HiveField(3)
  final String type;
  
  @HiveField(4)
  final String strength;
  
  @HiveField(5)
  final DateTime startDate;
  
  @HiveField(6)
  final DateTime? endDate;
  
  @HiveField(7)
  final List<DoseModel> doses;
  
  @HiveField(8)
  final bool isActive;
  
  @HiveField(9)
  final bool isOngoing;
  
  @HiveField(10)
  final DateTime createdAt;
  
  @HiveField(11)
  final DateTime updatedAt;

  MedicineModel({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.strength,
    required this.startDate,
    this.endDate,
    required this.doses,
    this.isActive = true,
    this.isOngoing = false,
    required this.createdAt,
    required this.updatedAt,
  });

  MedicineModel copyWith({
    String? id,
    String? name,
    String? description,
    String? type,
    String? strength,
    DateTime? startDate,
    DateTime? endDate,
    List<DoseModel>? doses,
    bool? isActive,
    bool? isOngoing,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MedicineModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      type: type ?? this.type,
      strength: strength ?? this.strength,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      doses: doses ?? this.doses,
      isActive: isActive ?? this.isActive,
      isOngoing: isOngoing ?? this.isOngoing,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }
}