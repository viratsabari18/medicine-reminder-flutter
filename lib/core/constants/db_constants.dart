class DbConstants {
  // Hive Box Names
  static const String medicineBox = 'medicines';
  static const String doseBox = 'doses';
  static const String doseOccurrenceBox = 'dose_occurrences';
  static const String settingsBox = 'settings';
  static const String syncBox = 'sync';
  
  // Hive Type IDs
  static const int medicineTypeId = 0;
  static const int doseTypeId = 1;
  static const int doseOccurrenceTypeId = 2;
  static const int settingsTypeId = 3;
  static const int occurrenceStatusTypeId = 4;
  static const int syncTypeId = 5;
  
  // Field Names (for queries)
  static const String fieldId = 'id';
  static const String fieldName = 'name';
  static const String fieldStartDate = 'startDate';
  static const String fieldEndDate = 'endDate';
  static const String fieldIsActive = 'isActive';
  static const String fieldIsOngoing = 'isOngoing';
  static const String fieldStatus = 'status';
  static const String fieldScheduledAt = 'scheduledAt';
  static const String fieldCreatedAt = 'createdAt';
  static const String fieldUpdatedAt = 'updatedAt';
  static const String fieldMedicineId = 'medicineId';
  static const String fieldDoseId = 'doseId';
  
  // Index Names
  static const String indexMedicineId = 'medicineId';
  static const String indexStatus = 'status';
  static const String indexScheduledAt = 'scheduledAt';
  static const String indexIsActive = 'isActive';
  
  // Batch Sizes
  static const int batchSize = 100;
  static const int queryLimit = 500;
  
  // Cache Duration (in milliseconds)
  static const int cacheDurationMs = 300000; // 5 minutes
  
  // Backup Settings
  static const int maxBackupCount = 5;
  static const String backupDirectory = 'backups';
  static const String backupFilePrefix = 'medicine_reminder_backup_';
  
  // Export/Import
  static const String exportFileName = 'medicine_reminder_data.json';
  static const String importFileName = 'medicine_reminder_data_import.json';
}