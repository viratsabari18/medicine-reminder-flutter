import 'package:hive/hive.dart';

part 'dose_model.g.dart';

@HiveType(typeId: 1)
class DoseModel {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String time; // Format: HH:mm
  
  @HiveField(2)
  final String quantity;
  
  @HiveField(3)
  final String unit;
  
  @HiveField(4)
  final String foodInstruction;

  DoseModel({
    required this.id,
    required this.time,
    required this.quantity,
    required this.unit,
    required this.foodInstruction,
  });

  DoseModel copyWith({
    String? id,
    String? time,
    String? quantity,
    String? unit,
    String? foodInstruction,
  }) {
    return DoseModel(
      id: id ?? this.id,
      time: time ?? this.time,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      foodInstruction: foodInstruction ?? this.foodInstruction,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DoseModel &&
        other.id == id &&
        other.time == time &&
        other.quantity == quantity &&
        other.unit == unit &&
        other.foodInstruction == foodInstruction;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        time.hashCode ^
        quantity.hashCode ^
        unit.hashCode ^
        foodInstruction.hashCode;
  }
}