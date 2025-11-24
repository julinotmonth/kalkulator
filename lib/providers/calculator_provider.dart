import 'package:flutter/material.dart';

class CalculatorProvider extends ChangeNotifier {
  String _display = '0';
  String _firstOperand = '';
  String _operator = '';
  bool _shouldResetDisplay = false;

  String get display => _display;

  void inputNumber(String number) {
    if (_shouldResetDisplay || _display == '0') {
      _display = number;
      _shouldResetDisplay = false;
    } else {
      _display += number;
    }
    notifyListeners();
  }

  void inputDecimal() {
    if (_shouldResetDisplay) {
      _display = '0.';
      _shouldResetDisplay = false;
    } else if (!_display.contains('.')) {
      _display += '.';
    }
    notifyListeners();
  }

  void setOperator(String op) {
    if (_firstOperand.isNotEmpty && !_shouldResetDisplay) {
      calculate();
    }
    _firstOperand = _display;
    _operator = op;
    _shouldResetDisplay = true;
    notifyListeners();
  }

  void calculate() {
    if (_firstOperand.isEmpty || _operator.isEmpty) return;

    double num1 = double.parse(_firstOperand);
    double num2 = double.parse(_display);
    double result = 0;

    switch (_operator) {
      case '+':
        result = num1 + num2;
        break;
      case '-':
        result = num1 - num2;
        break;
      case '×':
        result = num1 * num2;
        break;
      case '÷':
        result = num2 != 0 ? num1 / num2 : 0;
        break;
    }

    _display = result.toString();
    if (_display.endsWith('.0')) {
      _display = _display.substring(0, _display.length - 2);
    }
    _firstOperand = '';
    _operator = '';
    _shouldResetDisplay = true;
    notifyListeners();
  }

  void clear() {
    _display = '0';
    _firstOperand = '';
    _operator = '';
    _shouldResetDisplay = false;
    notifyListeners();
  }

  void deleteLast() {
    if (_display.length > 1) {
      _display = _display.substring(0, _display.length - 1);
    } else {
      _display = '0';
    }
    notifyListeners();
  }
}