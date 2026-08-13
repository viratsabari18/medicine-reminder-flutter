import 'package:medicine_reminder/domain/repositories/settings_repository.dart';

class ToggleNotificationsUseCase {
  final SettingsRepository repository;

  ToggleNotificationsUseCase(this.repository);

  Future<void> call() async {
    await repository.toggleNotifications();
  }
}