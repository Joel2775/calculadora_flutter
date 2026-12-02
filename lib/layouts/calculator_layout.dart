import 'package:flutter/material.dart';
import 'package:flutter_application_1/components/calculator_button.dart';
import 'package:flutter_application_1/components/calculator_display.dart';
import 'package:flutter_application_1/theme/calculator_theme.dart';

class CalculatorLayout extends StatelessWidget {
  const CalculatorLayout({
    required this.expression,
    required this.value,
    required this.preview,
    required this.isResult,
    required this.onKeyPressed,
    required this.onHistory,
    required this.onToggleScientific,
    required this.isScientific,
    required this.selectedOperator,
    super.key,
  });

  final String expression;
  final String value;
  final String? preview;
  final bool isResult;
  final ValueChanged<String> onKeyPressed;
  final VoidCallback onHistory;
  final VoidCallback onToggleScientific;
  final bool isScientific;
  final String? selectedOperator;

  static const _basicRows = [
    ['⌫', 'AC', '%', '÷'],
    ['7', '8', '9', '×'],
    ['4', '5', '6', '−'],
    ['1', '2', '3', '+'],
  ];

  static const _scientificRows = [
    ['sin', 'cos', 'tan', 'ln'],
    ['log', '√', 'x²', '1/x'],
  ];

  List<List<String>> get _rows =>
      isScientific ? [..._scientificRows, ..._basicRows] : _basicRows;

  @override
  Widget build(BuildContext context) {
    final keypadPadding = isScientific ? 4.0 : 6.0;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _HistoryButton(
                    buttonKey: const ValueKey('calculator_history_button'),
                    icon: Icons.history_rounded,
                    tooltip: 'Historial',
                    onPressed: onHistory,
                  ),
                  _HistoryButton(
                    buttonKey: const ValueKey('calculator_scientific_button'),
                    icon: isScientific
                        ? Icons.calculate_outlined
                        : Icons.science_outlined,
                    tooltip: isScientific
                        ? 'Calculadora básica'
                        : 'Calculadora científica',
                    onPressed: onToggleScientific,
                  ),
                ],
              ),
              Expanded(
                flex: isScientific ? 2 : 4,
                child: CalculatorDisplay(
                  expression: expression,
                  value: value,
                  preview: preview,
                  isResult: isResult,
                  isCompact: isScientific,
                ),
              ),
              Expanded(
                flex: isScientific ? 8 : 6,
                child: Column(
                  children: [
                    for (final row in _rows)
                      Expanded(
                        child: Row(
                          children: [
                            for (final key in row)
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsets.all(keypadPadding),
                                  child: CalculatorButton(
                                    label: key,
                                    onPressed: () => onKeyPressed(key),
                                    isSelected: key == selectedOperator,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.all(keypadPadding),
                              child: CalculatorButton(
                                label: '+/−',
                                onPressed: () => onKeyPressed('+/−'),
                              ),
                            ),
                          ),
                          for (final key in ['0', ',', '='])
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.all(keypadPadding),
                                child: CalculatorButton(
                                  label: key,
                                  onPressed: () => onKeyPressed(key),
                                  isEquals: key == '=',
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HistoryButton extends StatelessWidget {
  const _HistoryButton({
    required this.buttonKey,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final Key buttonKey;
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      key: buttonKey,
      onPressed: onPressed,
      icon: Icon(icon, size: 31, color: CalculatorColors.text),
      splashRadius: 24,
      tooltip: tooltip,
    );
  }
}
