import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';
import '../widgets/calculator_display.dart';
import '../widgets/calculator_button.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({Key? key}) : super(key: key);

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String? _pressedButton;

  void _onButtonPressed(String value) {
    setState(() {
      _pressedButton = value;
    });

    Future.delayed(const Duration(milliseconds: 100), () {
      setState(() {
        _pressedButton = null;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Kalkulator'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.grey[900],
      ),
      body: Column(
        children: [
          const CalculatorDisplay(),
          Expanded(
            flex: 5,
            child: Container(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  _buildButtonRow(['C', 'DEL', '÷']),
                  _buildButtonRow(['7', '8', '9', '×']),
                  _buildButtonRow(['4', '5', '6', '-']),
                  _buildButtonRow(['1', '2', '3', '+']),
                  _buildButtonRow(['0', '.', '=']),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButtonRow(List<String> buttons) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: buttons.map((button) {
          return Expanded(
            flex: button == '0' ? 2 : 1,
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: CalculatorButton(
                text: button,
                isPressed: _pressedButton == button,
                onPressed: () {
                  _onButtonPressed(button);
                  _handleButtonPress(button);
                },
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  void _handleButtonPress(String text) {
    final calculator = Provider.of<CalculatorProvider>(context, listen: false);

    if (text == 'C') {
      calculator.clear();
    } else if (text == 'DEL') {
      calculator.deleteLast();
    } else if (text == '=') {
      calculator.calculate();
    } else if (['+', '-', '×', '÷'].contains(text)) {
      calculator.setOperator(text);
    } else if (text == '.') {
      calculator.inputDecimal();
    } else {
      calculator.inputNumber(text);
    }
  }
}
