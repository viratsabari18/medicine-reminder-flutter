class Settings {
  final String id;
  final String reminderSound;
  final bool vibrationEnabled;
  final int defaultSnoozeMinutes;
  final bool notificationsEnabled;
  final DateTime updatedAt;

  Settings({
    required this.id,
    required this.reminderSound,
    required this.vibrationEnabled,
    required this.defaultSnoozeMinutes,
    required this.notificationsEnabled,
    required this.updatedAt,
  });

  Settings copyWith({
    String? id,
    String? reminderSound,
    bool? vibrationEnabled,
    int? defaultSnoozeMinutes,
    bool? notificationsEnabled,
    DateTime? updatedAt,
  }) {
    return Settings(
      id: id ?? this.id,
      reminderSound: reminderSound ?? this.reminderSound,
      vibrationEnabled: vibrationEnabled ?? this.vibrationEnabled,
      defaultSnoozeMinutes: defaultSnoozeMinutes ?? this.defaultSnoozeMinutes,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Settings &&
        other.id == id &&
        other.reminderSound == reminderSound &&
        other.vibrationEnabled == vibrationEnabled &&
        other.defaultSnoozeMinutes == defaultSnoozeMinutes &&
        other.notificationsEnabled == notificationsEnabled &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        reminderSound.hashCode ^
        vibrationEnabled.hashCode ^
        defaultSnoozeMinutes.hashCode ^
        notificationsEnabled.hashCode ^
        updatedAt.hashCode;
  }
}