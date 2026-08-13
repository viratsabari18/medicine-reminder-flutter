import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:medicine_reminder/core/theme/app_colors.dart';

class AppTextStyles {
  // Display Styles
  static TextStyle get displayLarge => GoogleFonts.poppins(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: AppColors.lightText,
        letterSpacing: 0,
        height: 1.2,
      );
  
  static TextStyle get displayMedium => GoogleFonts.poppins(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: AppColors.lightText,
        letterSpacing: 0,
        height: 1.2,
      );
  
  static TextStyle get displaySmall => GoogleFonts.poppins(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: AppColors.lightText,
        letterSpacing: 0,
        height: 1.2,
      );
  
  // Headline Styles
  static TextStyle get headlineLarge => GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.lightText,
        letterSpacing: 0,
        height: 1.3,
      );
  
  static TextStyle get headlineMedium => GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.lightText,
        letterSpacing: 0,
        height: 1.3,
      );
  
  static TextStyle get headlineSmall => GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.lightText,
        letterSpacing: 0,
        height: 1.3,
      );
  
  // Body Styles
  static TextStyle get bodyLarge => GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: AppColors.lightText,
        letterSpacing: 0,
        height: 1.5,
      );
  
  static TextStyle get bodyMedium => GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: AppColors.lightText,
        letterSpacing: 0,
        height: 1.5,
      );
  
  static TextStyle get bodySmall => GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: AppColors.lightTextSecondary,
        letterSpacing: 0,
        height: 1.5,
      );
  
  // Button Styles
  static TextStyle get buttonLarge => GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Colors.white,
        letterSpacing: 0.5,
        height: 1,
      );
  
  static TextStyle get buttonMedium => GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Colors.white,
        letterSpacing: 0.5,
        height: 1,
      );
  
  static TextStyle get buttonSmall => GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: Colors.white,
        letterSpacing: 0.5,
        height: 1,
      );
  
  // Label Styles
  static TextStyle get labelLarge => GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.lightTextSecondary,
        letterSpacing: 0,
        height: 1.2,
      );
  
  static TextStyle get labelMedium => GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AppColors.lightTextSecondary,
        letterSpacing: 0,
        height: 1.2,
      );
  
  static TextStyle get labelSmall => GoogleFonts.poppins(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        color: AppColors.lightTextSecondary,
        letterSpacing: 0,
        height: 1.2,
      );
  
  // Special Styles
  static TextStyle get title => GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.primary,
        letterSpacing: 0,
        height: 1.3,
      );
  
  static TextStyle get subtitle => GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: AppColors.lightTextSecondary,
        letterSpacing: 0,
        height: 1.4,
      );
  
  static TextStyle get caption => GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: AppColors.lightTextSecondary,
        letterSpacing: 0.3,
        height: 1.3,
      );
  
  static TextStyle get overline => GoogleFonts.poppins(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        color: AppColors.lightTextSecondary,
        letterSpacing: 0.5,
        height: 1.3,
        textBaseline: TextBaseline.alphabetic,
      );
  
  // Status Text Styles
  static TextStyle get statusPending => bodyMedium.copyWith(
        color: AppColors.pending,
        fontWeight: FontWeight.w500,
      );
  
  static TextStyle get statusTaken => bodyMedium.copyWith(
        color: AppColors.taken,
        fontWeight: FontWeight.w500,
      );
  
  static TextStyle get statusSkipped => bodyMedium.copyWith(
        color: AppColors.skipped,
        fontWeight: FontWeight.w500,
      );
  
  static TextStyle get statusMissed => bodyMedium.copyWith(
        color: AppColors.missed,
        fontWeight: FontWeight.w500,
      );
  
  static TextStyle get statusSnoozed => bodyMedium.copyWith(
        color: AppColors.snoozed,
        fontWeight: FontWeight.w500,
      );
  
  // Dark Theme Text Styles
  static TextStyle get darkDisplayLarge => displayLarge.copyWith(
        color: AppColors.darkText,
      );
  
  static TextStyle get darkBodyMedium => bodyMedium.copyWith(
        color: AppColors.darkText,
      );
  
  static TextStyle get darkBodySmall => bodySmall.copyWith(
        color: AppColors.darkTextSecondary,
      );
  
  // Helper Methods
  static TextStyle withColor(TextStyle style, Color color) {
    return style.copyWith(color: color);
  }
  
  static TextStyle withWeight(TextStyle style, FontWeight weight) {
    return style.copyWith(fontWeight: weight);
  }
  
  static TextStyle withSize(TextStyle style, double size) {
    return style.copyWith(fontSize: size);
  }
}