import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(seedColor: const Color(0xFF0066FF), brightness: Brightness.light);
    final textTheme = GoogleFonts.soraTextTheme().apply(bodyColor: colorScheme.onSurface, displayColor: colorScheme.onSurface);
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(backgroundColor: colorScheme.surface, foregroundColor: colorScheme.onSurface),
      extensions: <ThemeExtension<dynamic>>[AppColors.light()],
    );
  }

  static ThemeData dark() {
    final baseDark = ThemeData(brightness: Brightness.dark);
    final colorScheme = ColorScheme.fromSeed(seedColor: const Color(0xFF4C8DFF), brightness: Brightness.dark);
    final textTheme = GoogleFonts.soraTextTheme(baseDark.textTheme).apply(bodyColor: colorScheme.onSurface, displayColor: colorScheme.onSurface);
    return baseDark.copyWith(
      colorScheme: colorScheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(backgroundColor: colorScheme.surface, foregroundColor: colorScheme.onSurface),
      extensions: <ThemeExtension<dynamic>>[AppColors.dark()],
    );
  }
}
