import 'package:medicine_reminder/domain/repositories/settings_repository.dart';

class UpdateVibrationUseCase {
  final SettingsRepository repository;

  UpdateVibrationUseCase(this.repository);

  Future<void> call(bool enabled) async {
    await repository.updateVibrationEnabled(enabled);
  }
}