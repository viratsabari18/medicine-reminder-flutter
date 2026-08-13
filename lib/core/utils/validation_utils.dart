import 'package:medicine_reminder/core/constants/app_constants.dart';

class ValidationUtils {
  // Validate email
static bool isValidEmail(String email) {
  if (email.trim().isEmpty) return false;

  final emailRegex = RegExp(
    r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$",
  );

  return emailRegex.hasMatch(email.trim());
}
  // Validate phone number
  static bool isValidPhoneNumber(String phone) {
    if (phone.isEmpty) return false;
    final phoneRegex = RegExp(r'^[0-9]{10,15}$');
    return phoneRegex.hasMatch(phone.replaceAll(RegExp(r'[\s\-()+]'), ''));
  }
  
  // Validate medicine name
  static bool isValidMedicineName(String name) {
    if (name.isEmpty) return false;
    if (name.length < 2) return false;
    if (name.length > 100) return false;
    return true;
  }
  
  // Validate medicine description
  static bool isValidDescription(String description) {
    return description.length <= 500;
  }
  
  // Validate strength
  static bool isValidStrength(String strength) {
    if (strength.isEmpty) return false;
    final regex = RegExp(r'^[0-9]+(\.[0-9]+)?\s*(mg|g|mcg|ml|IU|%|mEq)$');
    return regex.hasMatch(strength);
  }
  
  // Validate dose quantity
  static bool isValidDoseQuantity(String quantity) {
    if (quantity.isEmpty) return false;
    final regex = RegExp(r'^[0-9]+(\.[0-9]+)?$');
    return regex.hasMatch(quantity);
  }
  
  // Validate time
  static bool isValidTime(String time) {
    if (time.isEmpty) return false;
    final regex = RegExp(r'^([0-1]?[0-9]|2[0-3]):[0-5][0-9]$');
    return regex.hasMatch(time);
  }
  
  // Validate date range
  static bool isValidDateRange(DateTime start, DateTime end) {
    if (start.isAfter(end)) return false;
    final difference = end.difference(start).inDays;
    if (difference > 365 * 5) return false; // Max 5 years
    return true;
  }
  
  // Validate future date
  static bool isFutureDate(DateTime date) {
    return date.isAfter(DateTime.now());
  }
  
  // Validate past date
  static bool isPastDate(DateTime date) {
    return date.isBefore(DateTime.now());
  }
  
  // Validate string length
  static bool isValidLength(String text, {int min = 0, int max = 255}) {
    return text.length >= min && text.length <= max;
  }
  
  // Check if string is empty or null
  static bool isEmpty(String? text) {
    return text == null || text.trim().isEmpty;
  }
  
  // Validate required field
  static String? validateRequired(String? value) {
    if (isEmpty(value)) {
      return AppConstants.requiredField;
    }
    return null;
  }
  
  // Validate dose count
  static bool isValidDoseCount(int count) {
    return count >= 1 && count <= 10;
  }
  
  // Validate snooze duration
  static bool isValidSnoozeDuration(int minutes) {
    return [5, 10, 15, 30].contains(minutes);
  }
  
  // Validate notification schedule
  static bool isValidScheduleTime(DateTime scheduledTime) {
    final now = DateTime.now();
    final maxScheduleTime = now.add(const Duration(days: 365));
    return scheduledTime.isAfter(now) && scheduledTime.isBefore(maxScheduleTime);
  }
  
  // Sanitize string
  static String sanitizeString(String text) {
    return text.trim().replaceAll(RegExp(r'\s+'), ' ');
  }
  
  // Validate ID format
  static bool isValidId(String id) {
    if (isEmpty(id)) return false;
    return id.length == 36; // UUID format
  }
}