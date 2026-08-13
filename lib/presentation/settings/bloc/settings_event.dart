import 'package:equatable/equatable.dart';

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [];
}

class LoadSettings extends SettingsEvent {
  const LoadSettings();
}

class UpdateSound extends SettingsEvent {
  final String soundName;
  const UpdateSound(this.soundName);
  @override
  List<Object?> get props => [soundName];
}

class UpdateVibration extends SettingsEvent {
  final bool enabled;
  const UpdateVibration(this.enabled);
  @override
  List<Object?> get props => [enabled];
}

class UpdateSnoozeDefault extends SettingsEvent {
  final int minutes;
  const UpdateSnoozeDefault(this.minutes);
  @override
  List<Object?> get props => [minutes];
}

class ToggleNotifications extends SettingsEvent {
  const ToggleNotifications();
}

class PlaySoundPreview extends SettingsEvent {
  final String soundId;
  const PlaySoundPreview(this.soundId);
  @override
  List<Object?> get props => [soundId];
}

class StopSoundPreview extends SettingsEvent {
  const StopSoundPreview();
}