class AppConstants {
  // App Information
  static const String appName = 'Medicine Reminder';
  static const String appVersion = '1.0.0';
  
  // Hive Box Names
  static const String medicineBox = 'medicines';
  static const String doseBox = 'doses';
  static const String doseOccurrenceBox = 'dose_occurrences';
  static const String settingsBox = 'settings';
  
  // Date Formats
  static const String dateFormat = 'dd MMM yyyy';
  static const String timeFormat = 'hh:mm a';
  static const String dateTimeFormat = 'dd MMM yyyy hh:mm a';
  static const String apiDateFormat = 'yyyy-MM-dd';
  static const String apiTimeFormat = 'HH:mm:ss';
  
  // Notification
  static const String notificationChannelId = 'medicine_reminder_channel';
  static const String notificationChannelName = 'Medicine Reminder';
  static const String notificationChannelDescription = 'Reminders for your medicines';
  
  // Default Values
  static const int defaultSnoozeMinutes = 10;
  static const bool defaultVibrationEnabled = true;
  static const bool defaultNotificationsEnabled = true;
  
  // Status Messages
  static const String pendingStatus = 'Pending';
  static const String takenStatus = 'Taken ✓';
  static const String skippedStatus = 'Skipped';
  static const String missedStatus = 'Missed ✗';
  
  // Error Messages
  static const String genericError = 'Something went wrong. Please try again.';
  static const String networkError = 'Please check your internet connection.';
  static const String medicineNotFound = 'Medicine not found.';
  static const String invalidDate = 'Please select a valid date.';
  static const String requiredField = 'This field is required.';
  static const String invalidTime = 'Please select a valid time.';
  
  // Success Messages
  static const String medicineAdded = 'Medicine added successfully!';
  static const String medicineUpdated = 'Medicine updated successfully!';
  static const String medicineDeleted = 'Medicine deleted successfully!';
  static const String doseTaken = 'Dose marked as taken!';
  static const String doseSkipped = 'Dose skipped!';
  
  // Route Names
  static const String routeSplash = '/splash';
  static const String routeDashboard = '/dashboard';
  static const String routeReminder = '/reminder';
  static const String routeMedicines = '/medicines';
  static const String routeAddMedicine = '/add-medicine';
  static const String routeEditMedicine = '/edit-medicine';
  static const String routeHistory = '/history';
  static const String routeSettings = '/settings';
}