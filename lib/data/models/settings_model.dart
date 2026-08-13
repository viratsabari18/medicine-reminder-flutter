import 'package:hive/hive.dart';

part 'settings_model.g.dart';

@HiveType(typeId: 3)
class SettingsModel extends HiveObject {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String reminderSound;
  
  @HiveField(2)
  final bool vibrationEnabled;
  
  @HiveField(3)
  final int defaultSnoozeMinutes;
  
  @HiveField(4)
  final bool notificationsEnabled;
  
  @HiveField(5)
  final DateTime updatedAt;

  SettingsModel({
    required this.id,
    required this.reminderSound,
    required this.vibrationEnabled,
    required this.defaultSnoozeMinutes,
    required this.notificationsEnabled,
    required this.updatedAt,
  });

  SettingsModel copyWith({
    String? id,
    String? reminderSound,
    bool? vibrationEnabled,
    int? defaultSnoozeMinutes,
    bool? notificationsEnabled,
    DateTime? updatedAt,
  }) {
    return SettingsModel(
      id: id ?? this.id,
      reminderSound: reminderSound ?? this.reminderSound,
      vibrationEnabled: vibrationEnabled ?? this.vibrationEnabled,
      defaultSnoozeMinutes: defaultSnoozeMinutes ?? this.defaultSnoozeMinutes,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }
}