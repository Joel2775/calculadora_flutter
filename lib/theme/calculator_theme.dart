import 'package:flutter/material.dart';

class CalculatorColors {
  static const background = Color(0xFFEDF1F4);
  static const shadow = Color(0xFFBEC6D1);
  static const highlight = Color(0xFFFFFFFF);
  static const text = Color(0xFF70757C);
  static const yellow = Color(0xFFF4C51D);
}

class CalculatorTheme {
  static ThemeData get light => ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: CalculatorColors.background,
    colorScheme: const ColorScheme.light(
      primary: CalculatorColors.yellow,
      surface: CalculatorColors.background,
    ),
    useMaterial3: true,
  );
}
