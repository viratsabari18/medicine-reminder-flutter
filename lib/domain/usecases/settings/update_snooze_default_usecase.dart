import 'package:medicine_reminder/domain/repositories/settings_repository.dart';

class UpdateSnoozeDefaultUseCase {
  final SettingsRepository repository;

  UpdateSnoozeDefaultUseCase(this.repository);

  Future<void> call(int minutes) async {
    await repository.updateDefaultSnooze(minutes);
  }
}