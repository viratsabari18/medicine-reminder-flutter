import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:medicine_reminder/data/datasources/local/hive_database.dart';
import 'package:medicine_reminder/data/repositories/medicine_repository_impl.dart';
import 'package:medicine_reminder/data/repositories/reminder_repository_impl.dart';
import 'package:medicine_reminder/data/repositories/settings_repository_impl.dart';
import 'package:medicine_reminder/data/services/notification_service.dart';
import 'package:medicine_reminder/data/services/scheduling_service.dart';
import 'package:medicine_reminder/data/services/sound_service.dart';
import 'package:medicine_reminder/data/services/vibration_service.dart';
import 'package:medicine_reminder/domain/repositories/medicine_repository.dart';
import 'package:medicine_reminder/domain/repositories/reminder_repository.dart';
import 'package:medicine_reminder/domain/repositories/settings_repository.dart';
import 'package:medicine_reminder/domain/usecases/medicine/add_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/medicine/delete_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/medicine/get_active_medicines_usecase.dart';
import 'package:medicine_reminder/domain/usecases/medicine/get_all_medicines_usecase.dart';
import 'package:medicine_reminder/domain/usecases/medicine/get_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/medicine/pause_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/medicine/resume_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/medicine/search_medicines_usecase.dart';
import 'package:medicine_reminder/domain/usecases/medicine/update_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/check_missed_occurrences_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/generate_occurrences_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/get_dose_occurrences_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/get_occurrences_by_date_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/get_occurrences_by_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/get_occurrences_by_status_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/get_todays_occurrences_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/skip_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/snooze_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/occurrence/take_medicine_usecase.dart';
import 'package:medicine_reminder/domain/usecases/settings/get_settings_usecase.dart';
import 'package:medicine_reminder/domain/usecases/settings/toggle_notifications_usecase.dart';
import 'package:medicine_reminder/domain/usecases/settings/update_settings_usecase.dart';
import 'package:medicine_reminder/domain/usecases/settings/update_snooze_default_usecase.dart';
import 'package:medicine_reminder/domain/usecases/settings/update_sound_usecase.dart';
import 'package:medicine_reminder/domain/usecases/settings/update_vibration_usecase.dart';
import 'package:medicine_reminder/domain/usecases/statistics/get_dashboard_stats_usecase.dart';
import 'package:medicine_reminder/domain/usecases/statistics/get_daily_stats_usecase.dart';
import 'package:medicine_reminder/domain/usecases/statistics/get_monthly_stats_usecase.dart';
import 'package:medicine_reminder/domain/usecases/statistics/get_weekly_stats_usecase.dart';
import 'package:medicine_reminder/presentation/dashboard/bloc/dashboard_bloc.dart';
import 'package:medicine_reminder/presentation/history/bloc/history_bloc.dart';
import 'package:medicine_reminder/presentation/medicine/add/bloc/add_medicine_bloc.dart';
import 'package:medicine_reminder/presentation/medicine/list/bloc/medicine_list_bloc.dart';
import 'package:medicine_reminder/presentation/reminder/bloc/reminder_bloc.dart';
import 'package:medicine_reminder/presentation/settings/bloc/settings_bloc.dart';
import 'package:medicine_reminder/presentation/splash/bloc/splash_bloc.dart';

final getIt = GetIt.instance;

Future<void> initDependencies() async {
  // Register Hive boxes
  final hiveDatabase = HiveDatabase();
  await hiveDatabase.init();
  getIt.registerSingleton<HiveDatabase>(hiveDatabase);
  
  // Register repositories
  getIt.registerLazySingleton<MedicineRepository>(
    () => MedicineRepositoryImpl(getIt<HiveDatabase>()),
  );
  getIt.registerLazySingleton<ReminderRepository>(
    () => ReminderRepositoryImpl(getIt<HiveDatabase>()),
  );
  getIt.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(getIt<HiveDatabase>()),
  );
  
  // Register services
  getIt.registerLazySingleton<NotificationService>(
    () => NotificationService(),
  );
  getIt.registerLazySingleton<SchedulingService>(
    () => SchedulingService(
      getIt<NotificationService>(),
      getIt<MedicineRepository>(),
      getIt<ReminderRepository>(),
    ),
  );
  getIt.registerLazySingleton<SoundService>(
    () => SoundService(),
  );
  getIt.registerLazySingleton<VibrationService>(
    () => VibrationService(),
  );
  
  // Register use cases - Medicine
  getIt.registerLazySingleton<AddMedicineUseCase>(
    () => AddMedicineUseCase(getIt<MedicineRepository>()),
  );
  getIt.registerLazySingleton<UpdateMedicineUseCase>(
    () => UpdateMedicineUseCase(getIt<MedicineRepository>()),
  );
  getIt.registerLazySingleton<DeleteMedicineUseCase>(
    () => DeleteMedicineUseCase(getIt<MedicineRepository>()),
  );
  getIt.registerLazySingleton<GetMedicineUseCase>(
    () => GetMedicineUseCase(getIt<MedicineRepository>()),
  );
  getIt.registerLazySingleton<GetAllMedicinesUseCase>(
    () => GetAllMedicinesUseCase(getIt<MedicineRepository>()),
  );
  getIt.registerLazySingleton<GetActiveMedicinesUseCase>(
    () => GetActiveMedicinesUseCase(getIt<MedicineRepository>()),
  );
  getIt.registerLazySingleton<PauseMedicineUseCase>(
    () => PauseMedicineUseCase(getIt<MedicineRepository>()),
  );
  getIt.registerLazySingleton<ResumeMedicineUseCase>(
    () => ResumeMedicineUseCase(getIt<MedicineRepository>()),
  );
  getIt.registerLazySingleton<SearchMedicinesUseCase>(
    () => SearchMedicinesUseCase(getIt<MedicineRepository>()),
  );
  
  // Register use cases - Occurrences
  getIt.registerLazySingleton<GenerateOccurrencesUseCase>(
    () => GenerateOccurrencesUseCase(
      getIt<MedicineRepository>(),
      getIt<ReminderRepository>(),
    ),
  );
  getIt.registerLazySingleton<GetTodaysOccurrencesUseCase>(
    () => GetTodaysOccurrencesUseCase(getIt<ReminderRepository>()),
  );
  getIt.registerLazySingleton<GetDoseOccurrencesUseCase>(
    () => GetDoseOccurrencesUseCase(getIt<ReminderRepository>()),
  );
  getIt.registerLazySingleton<GetOccurrencesByDateUseCase>(
    () => GetOccurrencesByDateUseCase(getIt<ReminderRepository>()),
  );
  getIt.registerLazySingleton<GetOccurrencesByMedicineUseCase>(
    () => GetOccurrencesByMedicineUseCase(getIt<ReminderRepository>()),
  );
  getIt.registerLazySingleton<GetOccurrencesByStatusUseCase>(
    () => GetOccurrencesByStatusUseCase(getIt<ReminderRepository>()),
  );
  getIt.registerLazySingleton<TakeMedicineUseCase>(
    () => TakeMedicineUseCase(getIt<ReminderRepository>()),
  );
  getIt.registerLazySingleton<SkipMedicineUseCase>(
    () => SkipMedicineUseCase(getIt<ReminderRepository>()),
  );
  getIt.registerLazySingleton<SnoozeMedicineUseCase>(
    () => SnoozeMedicineUseCase(getIt<ReminderRepository>()),
  );
  getIt.registerLazySingleton<CheckMissedOccurrencesUseCase>(
    () => CheckMissedOccurrencesUseCase(getIt<ReminderRepository>()),
  );
  
  // Register use cases - Settings
  getIt.registerLazySingleton<GetSettingsUseCase>(
    () => GetSettingsUseCase(getIt<SettingsRepository>()),
  );
  getIt.registerLazySingleton<UpdateSettingsUseCase>(
    () => UpdateSettingsUseCase(getIt<SettingsRepository>()),
  );
  getIt.registerLazySingleton<UpdateSoundUseCase>(
    () => UpdateSoundUseCase(getIt<SettingsRepository>()),
  );
  getIt.registerLazySingleton<UpdateVibrationUseCase>(
    () => UpdateVibrationUseCase(getIt<SettingsRepository>()),
  );
  getIt.registerLazySingleton<UpdateSnoozeDefaultUseCase>(
    () => UpdateSnoozeDefaultUseCase(getIt<SettingsRepository>()),
  );
  getIt.registerLazySingleton<ToggleNotificationsUseCase>(
    () => ToggleNotificationsUseCase(getIt<SettingsRepository>()),
  );
  
  // Register use cases - Statistics
  getIt.registerLazySingleton<GetDashboardStatsUseCase>(
    () => GetDashboardStatsUseCase(
      getIt<MedicineRepository>(),
      getIt<ReminderRepository>(),
    ),
  );
  getIt.registerLazySingleton<GetDailyStatsUseCase>(
    () => GetDailyStatsUseCase(getIt<ReminderRepository>()),
  );
  getIt.registerLazySingleton<GetWeeklyStatsUseCase>(
    () => GetWeeklyStatsUseCase(
      getIt<ReminderRepository>(),
      getIt<GetDailyStatsUseCase>(),
    ),
  );
  getIt.registerLazySingleton<GetMonthlyStatsUseCase>(
    () => GetMonthlyStatsUseCase(
      getIt<ReminderRepository>(),
      getIt<GetDailyStatsUseCase>(),
    ),
  );
  
  // Register BLoCs
  getIt.registerFactory<DashboardBloc>(
    () => DashboardBloc(
      getTodaysOccurrencesUseCase: getIt<GetTodaysOccurrencesUseCase>(),
      getDashboardStatsUseCase: getIt<GetDashboardStatsUseCase>(),
    ),
  );
  
  getIt.registerFactory<AddMedicineBloc>(
    () => AddMedicineBloc(
      addMedicineUseCase: getIt<AddMedicineUseCase>(),
      generateOccurrencesUseCase: getIt<GenerateOccurrencesUseCase>(),
    ),
  );
  
  getIt.registerFactory<MedicineListBloc>(
    () => MedicineListBloc(
      getAllMedicinesUseCase: getIt<GetAllMedicinesUseCase>(),
      getActiveMedicinesUseCase: getIt<GetActiveMedicinesUseCase>(),
      deleteMedicineUseCase: getIt<DeleteMedicineUseCase>(),
      pauseMedicineUseCase: getIt<PauseMedicineUseCase>(),
      resumeMedicineUseCase: getIt<ResumeMedicineUseCase>(),
      searchMedicinesUseCase: getIt<SearchMedicinesUseCase>(),
    ),
  );
  
  getIt.registerFactory<ReminderBloc>(
    () => ReminderBloc(
      getTodaysOccurrencesUseCase: getIt<GetTodaysOccurrencesUseCase>(),
      takeMedicineUseCase: getIt<TakeMedicineUseCase>(),
      skipMedicineUseCase: getIt<SkipMedicineUseCase>(),
      snoozeMedicineUseCase: getIt<SnoozeMedicineUseCase>(),
    ),
  );
  
  getIt.registerFactory<HistoryBloc>(
    () => HistoryBloc(
      getDoseOccurrencesUseCase: getIt<GetDoseOccurrencesUseCase>(),
      getOccurrencesByDateUseCase: getIt<GetOccurrencesByDateUseCase>(),
      getOccurrencesByStatusUseCase: getIt<GetOccurrencesByStatusUseCase>(),
      searchMedicinesUseCase: getIt<SearchMedicinesUseCase>(),
    ),
  );
  
  getIt.registerFactory<SettingsBloc>(
    () => SettingsBloc(
      getSettingsUseCase: getIt<GetSettingsUseCase>(),
      updateSettingsUseCase: getIt<UpdateSettingsUseCase>(),
      updateSoundUseCase: getIt<UpdateSoundUseCase>(),
      updateVibrationUseCase: getIt<UpdateVibrationUseCase>(),
      updateSnoozeDefaultUseCase: getIt<UpdateSnoozeDefaultUseCase>(),
      toggleNotificationsUseCase: getIt<ToggleNotificationsUseCase>(),
    ),
  );
  
  getIt.registerFactory<SplashBloc>(
    () => SplashBloc(
      getActiveMedicinesUseCase: getIt<GetActiveMedicinesUseCase>(),
      checkMissedOccurrencesUseCase: getIt<CheckMissedOccurrencesUseCase>(),
    ),
  );
}