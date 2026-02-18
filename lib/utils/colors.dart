import 'package:flutter/material.dart';

class AppColors {
  // Brand Colors
  static const Color primary = Color(0xFF0F62FE); // Modern Blue
  static const Color secondary = Color(0xFF393939); // Deep Grey
  static const Color accent = Color(0xFF00D1FF); // Cyan Accent

  // Backgrounds
  static const Color background = Color(0xFFF4F7FB);
  static const Color cardBg = Colors.white;
  static const Color surface = Colors.white;

  // Text Colors
  static const Color textMain = Color(0xFF161616);
  static const Color textSecondary = Color(0xFF525252);
  static const Color textHint = Color(0xFFA8A8A8);

  // Functional Colors
  static const Color success = Color(0xFF24A148);
  static const Color error = Color(0xFFDA1E28);
  static const Color warning = Color(0xFFF1C21B);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF0F62FE), Color(0xFF6929C4)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient glassGradient = LinearGradient(
    colors: [Colors.white70, Colors.white30],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
