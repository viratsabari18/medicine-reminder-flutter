import 'package:medicine_reminder/data/datasources/local/hive_database.dart';
import 'package:medicine_reminder/data/models/settings_model.dart';
import 'package:medicine_reminder/domain/entities/settings.dart';
import 'package:medicine_reminder/domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final HiveDatabase database;

  SettingsRepositoryImpl(this.database);

  @override
  Future<Settings> getSettings() async {
    final model = database.getDefaultSettings();
    if (model != null) {
      return _toEntity(model);
    }
    // Return default settings if none exist
    return _getDefaultSettings();
  }

  @override
  Future<void> saveSettings(Settings settings) async {
    final model = _toModel(settings);
    await database.saveSettings(model);
  }

  @override
  Future<void> updateReminderSound(String soundName) async {
    final currentSettings = await getSettings();
    final updatedSettings = currentSettings.copyWith(
      reminderSound: soundName,
      updatedAt: DateTime.now(),
    );
    await saveSettings(updatedSettings);
  }

  @override
  Future<void> updateVibrationEnabled(bool enabled) async {
    final currentSettings = await getSettings();
    final updatedSettings = currentSettings.copyWith(
      vibrationEnabled: enabled,
      updatedAt: DateTime.now(),
    );
    await saveSettings(updatedSettings);
  }

  @override
  Future<void> updateDefaultSnooze(int minutes) async {
    final currentSettings = await getSettings();
    final updatedSettings = currentSettings.copyWith(
      defaultSnoozeMinutes: minutes,
      updatedAt: DateTime.now(),
    );
    await saveSettings(updatedSettings);
  }

  @override
  Future<void> updateNotificationsEnabled(bool enabled) async {
    final currentSettings = await getSettings();
    final updatedSettings = currentSettings.copyWith(
      notificationsEnabled: enabled,
      updatedAt: DateTime.now(),
    );
    await saveSettings(updatedSettings);
  }

  @override
  Future<void> resetToDefaults() async {
    final defaultSettings = _getDefaultSettings();
    await saveSettings(defaultSettings);
  }

  @override
  Future<bool> getNotificationStatus() async {
    final settings = await getSettings();
    return settings.notificationsEnabled;
  }

  @override
  Future<String> getReminderSound() async {
    final settings = await getSettings();
    return settings.reminderSound;
  }

  @override
  Future<bool> getVibrationStatus() async {
    final settings = await getSettings();
    return settings.vibrationEnabled;
  }

  @override
  Future<int> getDefaultSnoozeMinutes() async {
    final settings = await getSettings();
    return settings.defaultSnoozeMinutes;
  }

  @override
  Future<void> toggleNotifications() async {
    final current = await getNotificationStatus();
    await updateNotificationsEnabled(!current);
  }

  @override
  Future<void> toggleVibration() async {
    final current = await getVibrationStatus();
    await updateVibrationEnabled(!current);
  }

  // Helper methods
  Settings _toEntity(SettingsModel model) {
    return Settings(
      id: model.id,
      reminderSound: model.reminderSound,
      vibrationEnabled: model.vibrationEnabled,
      defaultSnoozeMinutes: model.defaultSnoozeMinutes,
      notificationsEnabled: model.notificationsEnabled,
      updatedAt: model.updatedAt,
    );
  }

  SettingsModel _toModel(Settings settings) {
    return SettingsModel(
      id: settings.id,
      reminderSound: settings.reminderSound,
      vibrationEnabled: settings.vibrationEnabled,
      defaultSnoozeMinutes: settings.defaultSnoozeMinutes,
      notificationsEnabled: settings.notificationsEnabled,
      updatedAt: settings.updatedAt,
    );
  }

  Settings _getDefaultSettings() {
    return Settings(
      id: 'default_settings',
      reminderSound: 'default',
      vibrationEnabled: true,
      defaultSnoozeMinutes: 10,
      notificationsEnabled: true,
      updatedAt: DateTime.now(),
    );
  }
}