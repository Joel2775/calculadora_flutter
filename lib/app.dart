import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/calculator_screen.dart';
import 'package:flutter_application_1/theme/calculator_theme.dart';

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora',
      debugShowCheckedModeBanner: false,
      theme: CalculatorTheme.light,
      home: const CalculatorScreen(),
    );
  }
}
