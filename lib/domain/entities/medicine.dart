
import 'package:medicine_reminder/domain/entities/dose.dart';

class Medicine {
  final String id;
  final String name;
  final String description;
  final String type;
  final String strength;
  final DateTime startDate;
  final DateTime? endDate;
  final List<Dose> doses;
  final bool isActive;
  final bool isOngoing;
  final DateTime createdAt;
  final DateTime updatedAt;

  Medicine({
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

  Medicine copyWith({
    String? id,
    String? name,
    String? description,
    String? type,
    String? strength,
    DateTime? startDate,
    DateTime? endDate,
    List<Dose>? doses,
    bool? isActive,
    bool? isOngoing,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Medicine(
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

  bool get hasEndDate => endDate != null;
  bool get isWithinDateRange {
    final now = DateTime.now();
    if (now.isBefore(startDate)) return false;
    if (endDate != null && now.isAfter(endDate!)) return false;
    return true;
  }

  int get totalDosesPerDay => doses.length;

  int get totalOccurrences {
    if (endDate == null) return -1; // Ongoing
    final days = endDate!.difference(startDate).inDays + 1;
    return days * totalDosesPerDay;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Medicine &&
        other.id == id &&
        other.name == name &&
        other.description == description &&
        other.type == type &&
        other.strength == strength &&
        other.startDate == startDate &&
        other.endDate == endDate &&
        other.doses == doses &&
        other.isActive == isActive &&
        other.isOngoing == isOngoing;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        description.hashCode ^
        type.hashCode ^
        strength.hashCode ^
        startDate.hashCode ^
        endDate.hashCode ^
        doses.hashCode ^
        isActive.hashCode ^
        isOngoing.hashCode;
  }

}

  
