class NotificationConstants {
  // Channel IDs
  static const String mainChannelId = 'medicine_reminder_channel';
  static const String reminderChannelId = 'medicine_reminder_reminder';
  static const String updateChannelId = 'medicine_reminder_update';
  
  // Channel Names
  static const String mainChannelName = 'Medicine Reminder';
  static const String reminderChannelName = 'Medicine Reminders';
  static const String updateChannelName = 'Medicine Updates';
  
  // Channel Descriptions
  static const String mainChannelDescription = 'Notifications for medicine reminders';
  static const String reminderChannelDescription = 'Medicine dose reminders';
  static const String updateChannelDescription = 'Medicine schedule updates';
  
  // Notification IDs (prefixes)
  static const String notificationIdPrefix = 'med_reminder_';
  static const String snoozeIdPrefix = 'snooze_';
  static const String missedIdPrefix = 'missed_';
  
  // Notification Actions
  static const String actionTaken = 'TAKEN';
  static const String actionSnooze = 'SNOOZE';
  static const String actionSkip = 'SKIP';
  static const String actionDismiss = 'DISMISS';
  
  // Notification Action Labels
  static const String actionTakenLabel = '✓ Taken';
  static const String actionSnoozeLabel = 'Snooze';
  static const String actionSkipLabel = 'Skip';
  static const String actionDismissLabel = 'Dismiss';
  
  // Notification Payload Keys
  static const String payloadOccurrenceId = 'occurrenceId';
  static const String payloadMedicineId = 'medicineId';
  static const String payloadAction = 'action';
  static const String payloadSnoozeMinutes = 'snoozeMinutes';
  
  // Notification Defaults
  static const String defaultSound = 'default';
  static const int defaultImportance = 4; // MAX
  static const int defaultPriority = 2; // HIGH
  
  // Notification Icons (Android)
  static const String smallIcon = '@mipmap/ic_notification';
  static const String largeIcon = '@mipmap/ic_launcher';
  
  // iOS Notification Categories
  static const String iosCategory = 'medicine_reminder';
  
  // Vibration Patterns (milliseconds)
  static const List<int> vibrationPattern = [0, 500, 250, 500];
  static const List<int> vibrationPatternLong = [0, 1000, 500, 1000];
  static const List<int> vibrationPatternShort = [0, 300, 150, 300];
  
  // Timeouts (in seconds)
  static const int notificationTimeout = 60;
  static const int snoozeTimeout = 1800; // 30 minutes
  
  // Missed Status Check Delay (in milliseconds)
  static const int missedCheckDelayMs = 5000; // 5 seconds
  
  // Max Pending Notifications
  static const int maxPendingNotifications = 100;
}