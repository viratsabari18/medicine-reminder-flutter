import 'package:medicine_reminder/domain/entities/settings.dart';

abstract class SettingsRepository {
  Future<Settings> getSettings();
  Future<void> saveSettings(Settings settings);
  Future<void> updateReminderSound(String soundName);
  Future<void> updateVibrationEnabled(bool enabled);
  Future<void> updateDefaultSnooze(int minutes);
  Future<void> updateNotificationsEnabled(bool enabled);
  Future<void> resetToDefaults();
  Future<bool> getNotificationStatus();
  Future<String> getReminderSound();
  Future<bool> getVibrationStatus();
  Future<int> getDefaultSnoozeMinutes();
  Future<void> toggleNotifications();
  Future<void> toggleVibration();
}