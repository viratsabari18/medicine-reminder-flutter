import 'package:intl/intl.dart';

class TimeUtils {
  // Parse time from string (HH:mm format)
  static DateTime? parseTime(String timeString) {
    try {
      final parts = timeString.split(':');
      if (parts.length != 2) return null;
      
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      
      if (hour < 0 || hour > 23 || minute < 0 || minute > 59) return null;
      
      final now = DateTime.now();
      return DateTime(now.year, now.month, now.day, hour, minute);
    } catch (e) {
      return null;
    }
  }
  
  // Format time to string
  static String formatTime(DateTime time, {bool is24Hour = false}) {
    if (is24Hour) {
      return DateFormat('HH:mm').format(time);
    }
    return DateFormat('hh:mm a').format(time);
  }
  
  // Get time difference in minutes
  static int minutesBetween(DateTime from, DateTime to) {
    return to.difference(from).inMinutes;
  }
  
  // Add minutes to time
  static DateTime addMinutes(DateTime time, int minutes) {
    return time.add(Duration(minutes: minutes));
  }
  
  // Check if time is between two times
  static bool isBetween(DateTime time, DateTime start, DateTime end) {
    return time.isAfter(start) && time.isBefore(end);
  }
  
  // Get time of day as string (Morning, Afternoon, Evening, Night)
  static String getTimeOfDay(DateTime time) {
    final hour = time.hour;
    if (hour >= 5 && hour < 12) return 'Morning';
    if (hour >= 12 && hour < 17) return 'Afternoon';
    if (hour >= 17 && hour < 21) return 'Evening';
    return 'Night';
  }
  
  // Get closest snooze time
  static DateTime getClosestSnoozeTime(DateTime baseTime, int minutes) {
    return baseTime.add(Duration(minutes: minutes));
  }
  
  // Check if time is in the past
  static bool isPast(DateTime time) {
    final now = DateTime.now();
    return time.isBefore(now);
  }
  
  // Check if time is in the future
  static bool isFuture(DateTime time) {
    final now = DateTime.now();
    return time.isAfter(now);
  }
  
  // Get time until next occurrence in minutes
  static int minutesUntil(DateTime targetTime) {
    final now = DateTime.now();
    if (targetTime.isBefore(now)) return 0;
    return targetTime.difference(now).inMinutes;
  }
  
  // Combine date and time
  static DateTime combineDateTime(DateTime date, DateTime time) {
    return DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
  }
  
  // Get time slots for scheduling
  static List<String> getTimeSlots({
    int startHour = 0,
    int endHour = 23,
    int intervalMinutes = 15,
  }) {
    final List<String> slots = [];
    for (int hour = startHour; hour <= endHour; hour++) {
      for (int minute = 0; minute < 60; minute += intervalMinutes) {
        final time = DateTime(2024, 1, 1, hour, minute);
        slots.add(formatTime(time));
      }
    }
    return slots;
  }
  
  // Validate time format
  static bool isValidTimeFormat(String timeString) {
    final regex = RegExp(r'^([0-1]?[0-9]|2[0-3]):[0-5][0-9]$');
    return regex.hasMatch(timeString);
  }
  
  // Get time difference string
  static String getTimeDifferenceString(DateTime start, DateTime end) {
    final diff = end.difference(start);
    
    if (diff.inDays > 0) {
      return '${diff.inDays}d ${diff.inHours.remainder(24)}h';
    } else if (diff.inHours > 0) {
      return '${diff.inHours}h ${diff.inMinutes.remainder(60)}m';
    } else if (diff.inMinutes > 0) {
      return '${diff.inMinutes}m';
    } else {
      return '${diff.inSeconds}s';
    }
  }
}