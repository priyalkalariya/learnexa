import 'package:flutter/material.dart';

// Modern Color Scheme - Shared across all user pages
class AppColors {
  static const Color primaryBlue = Color(0xFF6366F1); // Indigo
  static const Color primaryPurple = Color(0xFF8B5CF6); // Purple
  static const Color accentPink = Color(0xFFEC4899); // Pink
  static const Color darkBlue = Color(0xFF1E293B); // Dark slate
  static const Color lightBlue = Color(0xFFE0E7FF); // Light indigo
  static const Color white = Color(0xFFFFFFFF);
  static const Color grey = Color(0xFF64748B);
  static const Color lightGrey = Color(0xFFF1F5F9);
  
  // Gradient colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6366F1), Color(0xFF8B5CF6), Color(0xFFEC4899)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFF8FAFC),
      Color(0xFFE0E7FF),
      Color(0xFFF3E8FF),
    ],
  );
}

