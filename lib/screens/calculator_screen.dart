import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_application_1/layouts/calculator_layout.dart';
import 'package:flutter_application_1/models/calculation_history_entry.dart';
import 'package:flutter_application_1/screens/calculator_history_screen.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  static const _operators = {'÷', '×', '−', '+'};
  static const _scientificOperators = {
    'sin',
    'cos',
    'tan',
    'ln',
    'log',
    '√',
    'x²',
    '1/x',
  };

  String _value = '0';
  String _expression = '';
  double? _firstOperand;
  String? _pendingOperator;
  bool _startNewEntry = false;
  bool _resultConfirmed = false;
  bool _isScientific = false;
  final List<CalculationHistoryEntry> _historyEntries = [];

  void _pressKey(String key) {
    setState(() {
      if (key == 'AC') {
        _clear();
      } else if (key == '⌫') {
        _backspace();
      } else if (key == '+/−') {
        _toggleSign();
      } else if (_scientificOperators.contains(key)) {
        _applyScientificOperator(key);
      } else if (key == '%') {
        _percent();
      } else if (_operators.contains(key)) {
        _selectOperator(key);
      } else if (key == '=') {
        _equals();
      } else {
        _enterDigit(key);
      }
    });
  }

  void _clear() {
    _value = '0';
    _expression = '';
    _firstOperand = null;
    _pendingOperator = null;
    _startNewEntry = false;
    _resultConfirmed = false;
  }

  void _enterDigit(String key) {
    if (_value == 'Error' || _startNewEntry) {
      if (_pendingOperator == null) _expression = '';
      _value = key == ',' ? '0.' : key;
      _startNewEntry = false;
      _resultConfirmed = false;
      return;
    }

    if (key == ',') {
      if (!_value.contains('.')) _value += '.';
    } else if (_value == '0') {
      _value = key;
    } else if (_value == '-0') {
      _value = '-$key';
    } else {
      _value += key;
    }
  }

  void _backspace() {
    if (_resultConfirmed) _expression = '';
    _resultConfirmed = false;
    if (_value == 'Error' || _startNewEntry) {
      if (_pendingOperator == null) _expression = '';
      _value = '0';
      _startNewEntry = false;
      return;
    }
    _value = _value.length > 1
        ? _value.substring(0, _value.length - 1)
        : '0';
    if (_value == '-') _value = '0';
  }

  void _toggleSign() {
    if (_value == 'Error') return;
    if (_resultConfirmed) _expression = '';
    _resultConfirmed = false;
    _value = _value.startsWith('-') ? _value.substring(1) : '-$_value';
  }

  void _percent() {
    if (_value == 'Error') return;
    _resultConfirmed = false;
    final operand = _currentValue;
    _expression = '${_displayNumber(operand)}%';
    _value = _formatNumber(operand / 100);
    _startNewEntry = true;
  }

  void _selectOperator(String operator) {
    if (_value == 'Error') return;
    if (_firstOperand != null &&
        _pendingOperator != null &&
        !_startNewEntry) {
      _calculate();
      if (_value == 'Error') return;
    }
    _firstOperand = _currentValue;
    _pendingOperator = operator;
    _expression = '${_displayNumber(_firstOperand!)}$operator';
    _startNewEntry = true;
    _resultConfirmed = false;
  }

  void _equals() {
    if (_value == 'Error' ||
        _firstOperand == null ||
        _pendingOperator == null) {
      return;
    }
    _expression =
        '${_displayNumber(_firstOperand!)}$_pendingOperator${_displayNumber(_currentValue)}';
    _calculate();
    _resultConfirmed = _value != 'Error';
    if (_resultConfirmed) {
      _recordCalculation(_expression, _displayNumber(_currentValue));
    }
    _firstOperand = null;
    _pendingOperator = null;
    _startNewEntry = true;
  }

  void _calculate() {
    final first = _firstOperand!;
    final second = _currentValue;
    final result = _computeResult(first, second);

    if (result == null || !result.isFinite) {
      _setError();
      return;
    }
    _value = _formatNumber(result);
  }

  void _applyScientificOperator(String operator) {
    if (_value == 'Error') return;
    final operand = _currentValue;
    final radians = operand * math.pi / 180;
    final result = switch (operator) {
      'sin' => math.sin(radians),
      'cos' => math.cos(radians),
      'tan' => math.cos(radians).abs() < 1e-12 ? null : math.tan(radians),
      'ln' => operand <= 0 ? null : math.log(operand),
      'log' => operand <= 0 ? null : math.log(operand) / math.ln10,
      '√' => operand < 0 ? null : math.sqrt(operand),
      'x²' => operand * operand,
      '1/x' => operand == 0 ? null : 1 / operand,
      _ => null,
    };

    _expression = switch (operator) {
      'x²' => '${_displayNumber(operand)}²',
      '1/x' => '1/${_displayNumber(operand)}',
      _ => '$operator(${_displayNumber(operand)})',
    };

    if (result == null || !result.isFinite) {
      _setError();
      return;
    }

    _value = _formatNumber(result);
    _startNewEntry = true;
    _resultConfirmed = true;
    _recordCalculation(_expression, _displayNumber(result));
  }

  double? _computeResult(double first, double second) => switch (
    _pendingOperator
  ) {
      '+' => first + second,
      '−' => first - second,
      '×' => first * second,
      '÷' => second == 0 ? null : first / second,
      _ => null,
    };

  String? get _preview {
    if (_firstOperand == null ||
        _pendingOperator == null ||
        _startNewEntry ||
        _value == 'Error') {
      return null;
    }
    final result = _computeResult(_firstOperand!, _currentValue);
    if (result == null || !result.isFinite) return null;
    return _displayNumber(result);
  }

  String get _visibleExpression {
    if (_firstOperand != null &&
        _pendingOperator != null &&
        !_startNewEntry &&
        _value != 'Error') {
      return '${_displayNumber(_firstOperand!)}$_pendingOperator${_displayNumber(_currentValue)}';
    }
    return _expression;
  }

  void _setError() {
    _value = 'Error';
    _firstOperand = null;
    _pendingOperator = null;
    _startNewEntry = true;
    _resultConfirmed = false;
  }

  void _recordCalculation(String expression, String result) {
    _historyEntries.insert(
      0,
      CalculationHistoryEntry(expression: expression, result: result),
    );
    if (_historyEntries.length > 50) _historyEntries.removeLast();
  }

  void _showHistory() {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (context) => CalculatorHistoryScreen(
          entries: List<CalculationHistoryEntry>.unmodifiable(_historyEntries),
        ),
      ),
    );
  }

  void _toggleScientific() {
    setState(() => _isScientific = !_isScientific);
  }

  double get _currentValue => double.tryParse(_value) ?? 0;

  String _formatNumber(double number) {
    if (number == 0) return '0';
    if (number.abs() >= 1e12 || number.abs() < 1e-8) {
      return number.toStringAsPrecision(8);
    }
    return number
        .toStringAsFixed(8)
        .replaceFirst(RegExp(r'\.?0+$'), '');
  }

  String _displayNumber(double number) =>
      _formatNumber(number).replaceAll('.', ',');

  String get _localizedValue =>
      _value == 'Error' ? _value : _value.replaceAll('.', ',');

  @override
  Widget build(BuildContext context) {
    return CalculatorLayout(
      expression: _visibleExpression,
      value: _localizedValue,
      preview: _preview,
      isResult: _resultConfirmed,
      onKeyPressed: _pressKey,
      onHistory: _showHistory,
      onToggleScientific: _toggleScientific,
      isScientific: _isScientific,
      selectedOperator: _pendingOperator,
    );
  }
}
