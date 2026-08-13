import 'package:intl/intl.dart';

class AppDateUtils {
  // Format date to string
  static String formatDate(DateTime date, {String pattern = 'dd MMM yyyy'}) {
    return DateFormat(pattern).format(date);
  }
  
  // Format time to string
  static String formatTime(DateTime time, {String pattern = 'hh:mm a'}) {
    return DateFormat(pattern).format(time);
  }
  
  // Parse date from string
  static DateTime? parseDate(String dateString, {String pattern = 'dd MMM yyyy'}) {
    try {
      return DateFormat(pattern).parse(dateString);
    } catch (e) {
      return null;
    }
  }
  
  // Get start of day
  static DateTime getStartOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }
  
  // Get end of day
  static DateTime getEndOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
  }
  
  // Check if date is today
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && 
           date.month == now.month && 
           date.day == now.day;
  }
  
  // Check if date is in the past
  static bool isPast(DateTime date) {
    final now = DateTime.now();
    return date.isBefore(now);
  }
  
  // Check if date is in the future
  static bool isFuture(DateTime date) {
    final now = DateTime.now();
    return date.isAfter(now);
  }
  
  // Get date difference in days
  static int daysBetween(DateTime from, DateTime to) {
    from = getStartOfDay(from);
    to = getStartOfDay(to);
    return to.difference(from).inDays;
  }
  
  // Add days to date
  static DateTime addDays(DateTime date, int days) {
    return date.add(Duration(days: days));
  }
  
  // Get date range
  static List<DateTime> getDateRange(DateTime start, DateTime end) {
    List<DateTime> dates = [];
    DateTime current = getStartOfDay(start);
    final endDate = getStartOfDay(end);
    
    while (current.isBefore(endDate) || current.isAtSameMomentAs(endDate)) {
      dates.add(current);
      current = addDays(current, 1);
    }
    
    return dates;
  }
  
  // Check if date is within range
  static bool isWithinRange(DateTime date, DateTime start, DateTime end) {
    final dateOnly = getStartOfDay(date);
    final startOnly = getStartOfDay(start);
    final endOnly = getStartOfDay(end);
    
    return (dateOnly.isAtSameMomentAs(startOnly) || dateOnly.isAfter(startOnly)) &&
           (dateOnly.isAtSameMomentAs(endOnly) || dateOnly.isBefore(endOnly));
  }
  
  // Get relative time string (e.g., "2 hours ago", "just now")
  static String getRelativeTime(DateTime dateTime) {
    final difference = DateTime.now().difference(dateTime);
    
    if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''} ago';
    } else {
      return 'just now';
    }
  }
}