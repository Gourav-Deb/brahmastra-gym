import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primaryCyan = Color(0xFF00E5FF);
  static const Color primaryPink = Color(0xFFFF4081);
  static const Color primaryGreen = Color(0xFF69F0AE);
  static const Color backgroundColor = Color(0xFF0A0A0A);
  static const Color glassColor = Colors.white10;

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: backgroundColor,
    primaryColor: primaryCyan,
    colorScheme: ColorScheme.dark(
      primary: primaryCyan,
      secondary: primaryPink,
      surface: Colors.white.withOpacity(0.05),
    ),
    textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme).copyWith(
      displayLarge: GoogleFonts.outfit(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Colors.white,
        letterSpacing: 1.2,
      ),
      bodyLarge: GoogleFonts.outfit(
        fontSize: 16,
        color: Colors.white70,
      ),
    ),
  );
}
