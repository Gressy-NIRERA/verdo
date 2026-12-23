import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class VerdoColors {
  static const background = Color(0xFF19201C);
  static const surface = Color(0xFF2A312D);
  static const yellow = Color(0xFFFFCF5C);
  static const green = Color(0xFF8CC474);
  static const price = Color(0xFF8DBF3F);
  static const pink = Color(0xFFEBA8A0);
  static const olive = Color(0xFFCFCB86);
  static const blue = Color(0xFF9DBDE8);
  static const secondary = Color(0xFF9BA39E);
  static const white = Color(0xFFF5F7F4);
  static const darkText = Color(0xFF19201C);
}

abstract final class VerdoSpace {
  static const x1 = 4.0;
  static const x2 = 8.0;
  static const x3 = 12.0;
  static const x4 = 16.0;
  static const x6 = 24.0;
  static const x8 = 32.0;
  static const smallRadius = 16.0;
  static const cardRadius = 28.0;
  static const pill = 999.0;
}

class AppTheme {
  static ThemeData get dark {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: VerdoColors.background,
      colorScheme: const ColorScheme.dark(
        primary: VerdoColors.green,
        secondary: VerdoColors.yellow,
        surface: VerdoColors.surface,
        onSurface: VerdoColors.white,
      ),
      textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
        bodyColor: VerdoColors.white,
        displayColor: VerdoColors.white,
      ),
      appBarTheme: const AppBarTheme(backgroundColor: VerdoColors.background),
    );
  }
}
