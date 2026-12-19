import 'package:flutter/material.dart';

abstract final class AppColors {
  static const green = Color(0xFF2EAB3B);
  static const darkGreen = Color(0xFF1B7A24);
  static const skyTop = Color(0xFF8ED8F8);
  static const skyBottom = Color(0xFFE8F9FF);
}

abstract final class AppTheme {
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorSchemeSeed: AppColors.green,
    fontFamily: 'Roboto',
  );
}
