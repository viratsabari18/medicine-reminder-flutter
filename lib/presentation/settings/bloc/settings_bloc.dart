import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/data/services/sound_service.dart';
import 'package:medicine_reminder/domain/usecases/settings/get_settings_usecase.dart';
import 'package:medicine_reminder/domain/usecases/settings/update_settings_usecase.dart';
import 'package:medicine_reminder/domain/usecases/settings/update_sound_usecase.dart';
import 'package:medicine_reminder/domain/usecases/settings/update_vibration_usecase.dart';
import 'package:medicine_reminder/domain/usecases/settings/update_snooze_default_usecase.dart';
import 'package:medicine_reminder/domain/usecases/settings/toggle_notifications_usecase.dart';
import 'package:medicine_reminder/presentation/settings/bloc/settings_event.dart';
import 'package:medicine_reminder/presentation/settings/bloc/settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final GetSettingsUseCase getSettingsUseCase;
  final UpdateSettingsUseCase updateSettingsUseCase;
  final UpdateSoundUseCase updateSoundUseCase;
  final UpdateVibrationUseCase updateVibrationUseCase;
  final UpdateSnoozeDefaultUseCase updateSnoozeDefaultUseCase;
  final ToggleNotificationsUseCase toggleNotificationsUseCase;
  final SoundService _soundService = SoundService();

  SettingsBloc({
    required this.getSettingsUseCase,
    required this.updateSettingsUseCase,
    required this.updateSoundUseCase,
    required this.updateVibrationUseCase,
    required this.updateSnoozeDefaultUseCase,
    required this.toggleNotificationsUseCase,
  }) : super(const SettingsInitial()) {
    on<LoadSettings>(_onLoadSettings);
    on<UpdateSound>(_onUpdateSound);
    on<UpdateVibration>(_onUpdateVibration);
    on<UpdateSnoozeDefault>(_onUpdateSnoozeDefault);
    on<ToggleNotifications>(_onToggleNotifications);
    on<PlaySoundPreview>(_onPlaySoundPreview);
    on<StopSoundPreview>(_onStopSoundPreview);
  }

  Future<void> _onLoadSettings(
    LoadSettings event,
    Emitter<SettingsState> emit,
  ) async {
    emit(const SettingsLoading());
    try {
      final settings = await getSettingsUseCase.call();
      emit(SettingsLoaded(settings: settings));
    } catch (e) {
      emit(SettingsError(message: e.toString()));
    }
  }

  Future<void> _onUpdateSound(
    UpdateSound event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await updateSoundUseCase.call(event.soundName);
      final settings = await getSettingsUseCase.call();
 emit(const SettingsSuccess(
  message: 'Sound updated successfully',
));

emit(SettingsLoaded(settings: settings));
    } catch (e) {
      emit(SettingsError(message: e.toString()));
    }
  }

  Future<void> _onUpdateVibration(
    UpdateVibration event,
    Emitter<SettingsState> emit,
  ) async {
    try {
  await updateVibrationUseCase.call(event.enabled);
final settings = await getSettingsUseCase.call();

emit(const SettingsSuccess(
  message: 'Vibration setting updated',
));

emit(SettingsLoaded(settings: settings));
    } catch (e) {
      emit(SettingsError(message: e.toString()));
    }
  }

  Future<void> _onUpdateSnoozeDefault(
    UpdateSnoozeDefault event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await updateSnoozeDefaultUseCase.call(event.minutes);
      final settings = await getSettingsUseCase.call();
    emit(const SettingsSuccess(
  message: 'Default snooze updated',
));

emit(SettingsLoaded(settings: settings));
    } catch (e) {
      emit(SettingsError(message: e.toString()));
    }
  }

  Future<void> _onToggleNotifications(
    ToggleNotifications event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await toggleNotificationsUseCase.call();
      final settings = await getSettingsUseCase.call();
 final status =
    settings.notificationsEnabled ? 'enabled' : 'disabled';

emit(
  SettingsSuccess(
    message: 'Notifications $status',
  ),
);

emit(
  SettingsLoaded(
    settings: settings,
  ),
);
    } catch (e) {
      emit(SettingsError(message: e.toString()));
    }
  }

  Future<void> _onPlaySoundPreview(
    PlaySoundPreview event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await _soundService.previewSound(
        event.soundId,
        duration: const Duration(seconds: 5),
      );
    } catch (e) {
      // Ignore sound preview errors
    }
  }

  Future<void> _onStopSoundPreview(
    StopSoundPreview event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await _soundService.stopPreview();
    } catch (e) {
      // Ignore sound stop errors
    }
  }

  @override
  Future<void> close() {
    _soundService.dispose();
    return super.close();
  }
}