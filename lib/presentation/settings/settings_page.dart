import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/domain/usecases/settings/get_settings_usecase.dart';
import 'package:medicine_reminder/domain/usecases/settings/update_settings_usecase.dart';
import 'package:medicine_reminder/domain/usecases/settings/update_sound_usecase.dart';
import 'package:medicine_reminder/domain/usecases/settings/update_vibration_usecase.dart';
import 'package:medicine_reminder/domain/usecases/settings/update_snooze_default_usecase.dart';
import 'package:medicine_reminder/domain/usecases/settings/toggle_notifications_usecase.dart';
import 'package:medicine_reminder/presentation/settings/bloc/settings_bloc.dart';
import 'package:medicine_reminder/presentation/settings/bloc/settings_event.dart';
import 'package:medicine_reminder/presentation/settings/settings_screen.dart';
import 'package:medicine_reminder/injection/dependency_injection.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SettingsBloc(
        getSettingsUseCase: getIt<GetSettingsUseCase>(),
        updateSettingsUseCase: getIt<UpdateSettingsUseCase>(),
        updateSoundUseCase: getIt<UpdateSoundUseCase>(),
        updateVibrationUseCase: getIt<UpdateVibrationUseCase>(),
        updateSnoozeDefaultUseCase: getIt<UpdateSnoozeDefaultUseCase>(),
        toggleNotificationsUseCase: getIt<ToggleNotificationsUseCase>(),
      )..add(const LoadSettings()),
      child: const SettingsScreen(),
    );
  }
}