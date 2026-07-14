import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF03363D); // Blue Whale
  static const Color secondary = Color(0xFFBDD9D7); // Jet Stream
  
  // Neutrals
  static const Color neutral1 = Color(0xFFF7F9F8); // Background
  static const Color neutral2 = Color(0xFFE6EEED); // Surface / Search Fill
  static const Color neutral3 = Color(0xFFA8B9B6); // Divider / Inactive
  static const Color neutral4 = Color(0xFF5C726F); // Secondary Text
  
  static const Color accent = Color(0xFFFF8A65); // Coral Accent

  // Semantic mappings
  static const Color background = neutral1;
  static const Color surface = neutral2;
  static const Color card = Colors.white;
  static const Color divider = neutral3;
  
  static const Color textPrimary = primary;
  static const Color textSecondary = neutral4;
  
  static const Color success = Color(0xFF2E8B57); // Keep as is or derive
  static const Color warning = accent;
  static const Color error = Color(0xFFD9534F);

  // Status Colors
  static const Color statusAvailable = secondary; // The image shows status available as light green pill with dark text
  static const Color statusBorrowed = primary;
  static const Color statusReserved = accent;
  static const Color statusOverdue = error;
}
