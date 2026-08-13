import 'package:medicine_reminder/domain/entities/settings.dart';
import 'package:medicine_reminder/domain/repositories/settings_repository.dart';

class UpdateSettingsUseCase {
  final SettingsRepository repository;

  UpdateSettingsUseCase(this.repository);

  Future<void> call(Settings settings) async {
    await repository.saveSettings(settings);
  }
}