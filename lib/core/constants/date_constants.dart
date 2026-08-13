class DateConstants {
  // Date Formats
  static const String dateFormat = 'dd MMM yyyy';
  static const String dateFormatShort = 'dd/MM/yyyy';
  static const String dateFormatLong = 'EEEE, dd MMMM yyyy';
  static const String dateFormatAPI = 'yyyy-MM-dd';
  static const String dateFormatDisplay = 'dd MMM yyyy';
  static const String dateFormatWithDay = 'EEE, dd MMM';
  
  // Time Formats
  static const String timeFormat = 'hh:mm a';
  static const String timeFormat24 = 'HH:mm';
  static const String timeFormatAPI = 'HH:mm:ss';
  static const String timeFormatDisplay = 'hh:mm a';
  static const String timeFormatShort = 'h:mm a';
  
  // DateTime Formats
  static const String dateTimeFormat = 'dd MMM yyyy hh:mm a';
  static const String dateTimeFormatAPI = 'yyyy-MM-dd HH:mm:ss';
  static const String dateTimeFormatShort = 'dd/MM/yyyy hh:mm a';
  
  // Default Date Ranges
  static const int defaultStartDaysOffset = 0; // Today
  static const int defaultEndDaysOffset = 7; // 7 days from now
  
  // Snooze Options (in minutes)
  static const List<int> snoozeOptions = [5, 10, 15, 30];
  
  // Reminder Lead Time (in minutes)
  static const int reminderLeadTimeMinutes = 0;
  
  // Missed Check Interval (in minutes)
  static const int missedCheckIntervalMinutes = 1;
  
  // Notification Reschedule Offset (in minutes)
  static const int notificationRescheduleOffset = 1;
  
  // Max Future Days for Scheduling (to prevent infinite scheduling)
  static const int maxFutureDays = 365; // 1 year
  
  // Date Validation
  static const int minYear = 2000;
  static const int maxYear = 2100;
}