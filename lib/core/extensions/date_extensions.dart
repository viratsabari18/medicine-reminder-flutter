import 'package:intl/intl.dart';

extension DateTimeExtensions on DateTime {
  // Format to string
  String formatDate({String pattern = 'dd MMM yyyy'}) {
    return DateFormat(pattern).format(this);
  }
  
  String formatTime({String pattern = 'hh:mm a'}) {
    return DateFormat(pattern).format(this);
  }
  
  String formatDateTime({String pattern = 'dd MMM yyyy hh:mm a'}) {
    return DateFormat(pattern).format(this);
  }
  
  // Get start of day
  DateTime get startOfDay {
    return DateTime(year, month, day);
  }
  
  // Get end of day
  DateTime get endOfDay {
    return DateTime(year, month, day, 23, 59, 59, 999);
  }
  
  // Check if same day
  bool isSameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }
  
  // Check if today
  bool get isToday {
    final now = DateTime.now();
    return isSameDay(now);
  }
  
  // Check if in the past
  bool get isPast {
    return isBefore(DateTime.now());
  }
  
  // Check if in the future
  bool get isFuture {
    return isAfter(DateTime.now());
  }
  
  // Add days
  DateTime addDays(int days) {
    return add(Duration(days: days));
  }
  
  // Get days difference
  int daysDifference(DateTime other) {
    return other.startOfDay.difference(startOfDay).inDays;
  }
  
  // Check if within range
  bool isWithinRange(DateTime start, DateTime end) {
    final dateOnly = startOfDay;
    final startOnly = start.startOfDay;
    final endOnly = end.startOfDay;
    
    return (dateOnly.isAtSameMomentAs(startOnly) || dateOnly.isAfter(startOnly)) &&
           (dateOnly.isAtSameMomentAs(endOnly) || dateOnly.isBefore(endOnly));
  }
  
  // Get day of week name
  String get dayOfWeekName {
    return DateFormat('EEEE').format(this);
  }
  
  // Get short day of week name
  String get shortDayOfWeekName {
    return DateFormat('EEE').format(this);
  }
  
  // Get month name
  String get monthName {
    return DateFormat('MMMM').format(this);
  }
  
  // Get short month name
  String get shortMonthName {
    return DateFormat('MMM').format(this);
  }
}