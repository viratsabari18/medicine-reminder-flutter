import 'package:intl/intl.dart';

extension StringExtensions on String {
  // Capitalize first letter
  String get capitalizeFirst {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }
  
  // Capitalize each word
  String get capitalizeEachWord {
    if (isEmpty) return this;
    return split(' ').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
  }
  
  // Check if string is null or empty
  bool get isNullOrEmpty => trim().isEmpty;
  
  // Convert to int safely
  int? toIntOrNull() {
    try {
      return int.parse(this);
    } catch (e) {
      return null;
    }
  }
  
  // Convert to double safely
  double? toDoubleOrNull() {
    try {
      return double.parse(this);
    } catch (e) {
      return null;
    }
  }
  
  // Truncate with ellipsis
  String truncate(int maxLength, {String ellipsis = '...'}) {
    if (length <= maxLength) return this;
    return substring(0, maxLength) + ellipsis;
  }
  
  // Check if string contains only letters
  bool get isOnlyLetters {
    return RegExp(r'^[a-zA-Z\s]+$').hasMatch(this);
  }
  
  // Check if string contains only numbers
  bool get isOnlyNumbers {
    return RegExp(r'^[0-9]+$').hasMatch(this);
  }
  
  // Check if string is alphanumeric
  bool get isAlphanumeric {
    return RegExp(r'^[a-zA-Z0-9]+$').hasMatch(this);
  }
  
  // Remove all whitespace
  String get removeWhitespace {
    return replaceAll(RegExp(r'\s+'), '');
  }
  
  // Get initials
  String get initials {
    if (isEmpty) return '';
    final words = trim().split(' ');
    if (words.length == 1) return words[0][0].toUpperCase();
    return words[0][0].toUpperCase() + words[1][0].toUpperCase();
  }
  
  // Mask string (hide middle characters)
  String mask({int visibleStart = 2, int visibleEnd = 2, String maskChar = '*'}) {
    if (length <= visibleStart + visibleEnd) return this;
    final start = substring(0, visibleStart);
    final end = substring(length - visibleEnd);
    final maskedLength = length - visibleStart - visibleEnd;
    return start + maskChar * maskedLength + end;
  }
  
  // Check if string is email
bool get isEmail {
  final emailRegex = RegExp(
    r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$",
  );

  return emailRegex.hasMatch(this);
}
  
  // Check if string is phone number
  bool get isPhoneNumber {
    final phoneRegex = RegExp(r'^[0-9]{10,15}$');
    return phoneRegex.hasMatch(replaceAll(RegExp(r'[\s\-()+]'), ''));
  }
  
  // Convert to URL slug
  String get toSlug {
    return toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9\s-]'), '')
        .replaceAll(RegExp(r'\s+'), '-')
        .replaceAll(RegExp(r'-+'), '-')
        .trim();
  }
  
  // Get word count
  int get wordCount {
    if (isEmpty) return 0;
    return split(RegExp(r'\s+')).length;
  }
  
  // Check if string contains special characters
  bool get hasSpecialCharacters {
    return RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(this);
  }
  
  // Pad with zeros
  String padZero(int length) {
    return padLeft(length, '0');
  }
}