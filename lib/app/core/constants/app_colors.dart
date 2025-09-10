import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(
    0xFFF1F8E9,
  ); // Very light green background
  static const Color card = Color(0xFFFFFFFF); // Pure white for cards
  static const Color primary = Color(0xFF4CAF50); // Same green primary
  static const Color textPrimary = Color(0xFF1B5E20); // Dark green for text
  static const Color textSecondary = Color(
    0xFF558B2F,
  ); // Medium green for secondary text
  static const Color link = Color(0xFF2E7D32); // Dark green for links
  static const Color success = Color(0xFF2E7D32); // Dark green for success messages
  static const Color inputHint = Color(0xFF81C784); // Light green for hints
  static const Color error = Color.fromARGB(255, 129, 1, 1); // Dark red for errors

}

class AppGradients {
  // Professional gradient for buttons and highlights
  static const Gradient buttonGradient = LinearGradient(
    colors: [Color(0xFF4CAF50), Color(0xFF388E3C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Header gradient for app bars and headers
  static const Gradient headerGradient = LinearGradient(
    colors: [Color(0xFF66BB6A), Color(0xFF4CAF50)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Card gradient for special containers
  static const Gradient cardGradient = LinearGradient(
    colors: [Color(0xFF2D4A32), Color(0xFF1B2B1F)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
