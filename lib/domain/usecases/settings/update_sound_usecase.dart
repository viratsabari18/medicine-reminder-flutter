import 'package:medicine_reminder/domain/repositories/settings_repository.dart';

class UpdateSoundUseCase {
  final SettingsRepository repository;

  UpdateSoundUseCase(this.repository);

  Future<void> call(String soundName) async {
    await repository.updateReminderSound(soundName);
  }
}