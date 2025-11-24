import 'package:flutter/material.dart';

class CalculatorButton extends StatelessWidget {
  final String text;
  final bool isPressed;
  final VoidCallback onPressed;

  const CalculatorButton({
    Key? key,
    required this.text,
    required this.isPressed,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color buttonColor;
    Color textColor = Colors.white;

    if (text == 'C' || text == 'DEL') {
      buttonColor = Colors.grey[800]!;
    } else if (['+', '-', '×', '÷', '='].contains(text)) {
      buttonColor = Colors.orange;
    } else {
      buttonColor = Colors.grey[850]!;
    }

    return Material(
      color: isPressed ? buttonColor.withOpacity(0.5) : buttonColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onPressed,
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}