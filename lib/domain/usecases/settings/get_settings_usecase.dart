import 'package:medicine_reminder/domain/entities/settings.dart';
import 'package:medicine_reminder/domain/repositories/settings_repository.dart';

class GetSettingsUseCase {
  final SettingsRepository repository;

  GetSettingsUseCase(this.repository);

  Future<Settings> call() async {
    return await repository.getSettings();
  }
}