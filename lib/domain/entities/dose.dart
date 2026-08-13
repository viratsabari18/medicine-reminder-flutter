class Dose {
  final String id;
  final String time;
  final String quantity;
  final String unit;
  final String foodInstruction;

  Dose({
    required this.id,
    required this.time,
    required this.quantity,
    required this.unit,
    required this.foodInstruction,
  });

  Dose copyWith({
    String? id,
    String? time,
    String? quantity,
    String? unit,
    String? foodInstruction,
  }) {
    return Dose(
      id: id ?? this.id,
      time: time ?? this.time,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      foodInstruction: foodInstruction ?? this.foodInstruction,
    );
  }

  String get displayTime {
    final parts = time.split(':');
    if (parts.length != 2) return time;
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);
    final ampm = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : hour == 0 ? 12 : hour;
    return '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $ampm';
  }

  String get displayDose => '$quantity $unit';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Dose &&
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